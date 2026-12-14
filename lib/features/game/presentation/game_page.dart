import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/audio/sound_service.dart';
import '../../../core/l10n_helpers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/router.dart';
import '../../../core/theme/blueprint.dart';
import '../../../core/widgets/bp_widgets.dart';
import '../../../core/widgets/brand_home.dart';
import '../../../data/firestore_repository.dart';
import '../../achievements/achievement_toast.dart';
import '../../adventure/adventure_store.dart';
import '../../challenges/challenge_store.dart';
import '../../achievements/achievements.dart';
import '../../auth/guest.dart';
import '../../daily/daily.dart';
import '../../daily/daily_share.dart';
import '../../help/help_page.dart';
import '../../settings/settings_controller.dart';
import '../application/catalog_provider.dart';
import '../application/game_controller.dart';
import '../domain/adventure.dart';
import '../domain/challenge.dart';
import '../domain/evaluator.dart';
import '../domain/expr.dart';
import '../domain/format.dart';
import '../domain/hints.dart';
import '../domain/level.dart';
import '../domain/rules.dart';
import '../domain/solution_codec.dart';
import '../domain/strip.dart';
import 'fly_back_overlay.dart';
import 'coach_overlay.dart';
import 'formula_panel.dart';
import 'operator_palette.dart';
import 'result_sheet.dart';
import 'skip_dialog.dart';
import 'strip_view.dart';
import 'tree_view.dart';
import '../../auth/account_button.dart';

const tutorialNumber = '1236';

class GamePage extends ConsumerStatefulWidget {
  const GamePage({super.key});

  @override
  ConsumerState<GamePage> createState() => _GamePageState();
}

class _GamePageState extends ConsumerState<GamePage> {
  final _paletteKeys = PaletteKeys();
  final _stripGeometry = StripGeometry();
  final _slots = SlotLocator();
  final _focus = FocusNode(debugLabel: 'game');
  bool _sheetVisible = false;
  bool _flying = false;

  int? _stars;

  bool? _runRecord;
  int? _runBest;

  Timer? _autoNext;

  GameController get _ctrl => ref.read(gameControllerProvider.notifier);
  SoundService get _sound => ref.read(soundProvider);

  @override
  void initState() {
    super.initState();
    final s = ref.read(gameControllerProvider);
    if (s?.phase == GamePhase.revealed) _sheetVisible = true;
    if (s?.run case final run? when run.over && !run.recorded) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _finishRun());
    }
    if (s?.phase == GamePhase.solved && s?.run != null) {
      _sheetVisible = true;
    } else if (s?.phase == GamePhase.solved) {
      _sheetVisible = true;
      if (s!.saveStatus == SaveStatus.failed) WidgetsBinding.instance.addPostFrameCallback((_) => _save());
    }
  }

  @override
  void dispose() {
    _autoNext?.cancel();
    _focus.dispose();
    super.dispose();
  }

  void _buzz({bool strong = false}) {
    if (!ref.read(settingsProvider).haptics) return;
    strong ? HapticFeedback.heavyImpact() : HapticFeedback.selectionClick();
  }

  List<FlyItem> _flyItems() {
    final s = ref.read(gameControllerProvider);
    if (s == null) return const [];
    return [
      for (var i = 0; i < s.strip.length; i++)
        if (!s.strip.tokens[i].isDigit)
          if (_stripGeometry.globalCenter(i) case final from?)
            if (_paletteKeys.globalCenter(PaletteKeys.keyOf(s.strip.tokens[i])) case final to?)
              FlyItem(label: s.strip.tokens[i].symbol(), from: from, to: to),
    ];
  }

  Future<void> _verify() async {
    if (_flying) return;
    final items = _flyItems();
    final s0 = ref.read(gameControllerProvider);
    final streak = s0 == null || s0.practice ? 0 : (ref.read(profileProvider).value?.streak ?? 0);
    switch (_ctrl.check(streak: streak)) {
      case CheckResult.notReady:
        return;
      case CheckResult.error:
      case CheckResult.wrong:
      case CheckResult.ruleBroken:
        _sound.play(Sfx.error);
        _buzz(strong: true);
      case CheckResult.right when s0?.run != null:
        _sound.play(Sfx.success);
        unawaited(_countPlayedDay().then((_) => ref.invalidate(profileProvider)));
        setState(() => _sheetVisible = true);
        _autoNext?.cancel();
        _autoNext = Timer(const Duration(milliseconds: 2500), () {
          final now = ref.read(gameControllerProvider);
          if (mounted && now?.run != null && now!.phase == GamePhase.solved) _goNext(now);
        });
      case CheckResult.right:
        _sound.play(Sfx.success);
        _flying = true;
        final save = _save();
        if (!MediaQuery.disableAnimationsOf(context)) await runFlyBack(context, items);
        _flying = false;
        if (mounted) setState(() => _sheetVisible = true);
        await save;
        if (mounted) await maybeRemindGuest(context, ref);
    }
  }

  Future<bool> _countPlayedDay() async {
    final repo = ref.read(repositoryProvider);
    if (repo == null) return false;
    try {
      return await repo.recordPlayedDay(Daily.keyFor(DateTime.now()));
    } catch (_) {
      return false;
    }
  }

  Future<void> _save() async {
    final s = ref.read(gameControllerProvider);
    if (s == null) return;
    if (s.mode == GameMode.educational) {
      final catalog = await ref.read(catalogProvider.future);
      final lesson = catalog.lessons.where((x) => x.practice.number == s.number).firstOrNull;
      if (lesson != null) ref.read(settingsProvider.notifier).markLessonDone(lesson.op.name);
    }
    final newDay = await _countPlayedDay();
    if (s.practice) {
      _ctrl.setSaveResult(SaveStatus.none);
      if (newDay) ref.invalidate(profileProvider);
      return;
    }
    if (s.mode == GameMode.adventure && s.stage != null) {
      final stars = AdventureStars.of(
        inTime: s.solvedInTime,
        hints: s.hintsUsed,
        secondsLeft: s.scoringSecondsLeft,
        levelSeconds: s.level.seconds,
      );
      if (mounted) setState(() => _stars = stars);
      unawaited(recordAdventureStars(ref, '${s.level.name}_${s.number}', stars));
    }
    final repo = ref.read(repositoryProvider);
    if (repo == null) {
      _ctrl.setSaveResult(SaveStatus.failed);
      return;
    }
    _ctrl.setSaveResult(SaveStatus.saving);
    try {
      final out = await repo.saveSolved(
        level: s.level,
        number: s.number,
        expression: linearText(s.board),
        latex: latexOf(s.board),
        points: s.pointsEarned,
        seconds: s.elapsed,
        inTime: s.solvedInTime,
        hints: s.hintsUsed,
        blind: !s.sawLiveValues,
      );
      _ctrl.setSaveResult(
        out.isNew ? SaveStatus.savedNew : SaveStatus.savedReplay,
        totalPoints: out.totalPoints,
        pointsEarned: out.pointsAwarded,
      );
      if (s.mode == GameMode.daily) {
        await repo.finishDaily(
          Daily.keyFor(DateTime.now()),
          solved: true,
          seconds: s.elapsed,
          hints: s.hintsUsed,
          blind: !s.sawLiveValues,
          solution: SolutionCodec.encodeBoard(s.board),
        );
      }
      ref.invalidate(profileProvider);
      if (out.isNew) ref.invalidate(adventureStarsProvider);
      if (out.isNew || newDay || s.mode == GameMode.daily) await _checkAchievements(repo, s);
    } catch (_) {
      _ctrl.setSaveResult(SaveStatus.failed);
    }
  }

  Future<void> _checkAchievements(FirestoreRepository repo, GameState s) async {
    try {
      final profile = await ref.read(profileProvider.future);
      if (profile == null) return;
      final catalog = await ref.read(catalogProvider.future);
      final stars = catalog.lookup(s.level, s.number)?.stars;
      final unlocked = Achievement.newlyReached(profile, solvedStars: stars);
      if (unlocked.isEmpty) return;
      await repo.unlockAchievements(unlocked.map((a) => a.name));
      ref.invalidate(profileProvider);
      if (!mounted) return;
      await showAchievementToasts(context, unlocked);
    } catch (_) {}
  }

  Future<void> _finishRun() async {
    final run = ref.read(gameControllerProvider)?.run;
    if (run == null || !run.over || run.recorded) return;
    _ctrl.markRunRecorded();
    final record = await recordChallengeRun(ref, run);
    final stats = await ref.read(challengeStatsProvider.future);
    if (!mounted) return;
    setState(() {
      _runRecord = record;
      _runBest = stats[run.kind]?.best;
    });
  }

  void _failDaily(GameState s) {
    if (s.mode != GameMode.daily) return;
    ref
        .read(repositoryProvider)
        ?.finishDaily(Daily.keyFor(DateTime.now()), solved: false, seconds: s.elapsed, hints: s.hintsUsed, blind: false)
        .then((_) => ref.invalidate(profileProvider))
        .catchError((_) {});
  }

  Future<String?> _dailyText() async {
    final s = ref.read(gameControllerProvider);
    if (s == null) return null;
    final profile = await ref.read(profileProvider.future);
    if (!mounted) return null;
    final solved = s.phase == GamePhase.solved;
    final streak = profile?.streakAfter(Daily.keyFor(DateTime.now()), solved: solved) ?? 0;
    return Daily.shareText(
      key: Daily.keyFor(DateTime.now()),
      solved: solved,
      seconds: s.elapsed,
      referenceSeconds: s.level.seconds,
      hints: s.hintsUsed,
      blind: !s.sawLiveValues,
      streak: streak,
      labels: dailyShareLabels(context.l10n, hints: s.hintsUsed, streak: streak),
      link: dailyShareLink,
    );
  }

  Future<void> _shareDaily(BuildContext from) async {
    final text = await _dailyText();
    if (text != null && from.mounted) await shareDailyText(from, text);
  }

  Future<void> _copyDaily() async {
    final text = await _dailyText();
    if (text != null && mounted) await copyDailyText(context, text);
  }

  Future<void> _hint() async {
    final s = ref.read(gameControllerProvider);
    if (s == null || !s.canHint) return;
    if (s.hintsUsed == 2) {
      final l = context.l10n;
      final ok = await _ctrl.whileHeld(
        () => showChoiceDialog(context, title: l.hintRevealTitle, body: l.hintRevealBody, primary: l.skipYes),
      );
      if (ok != true || !mounted) return;
    }
    final solution = s.solution ?? await ref.read(solutionProvider((s.level, s.number)).future);
    if (!mounted || solution == null) return;
    _sound.play(Sfx.tap);
    final wasLast = s.hintsUsed == 2;
    _ctrl.useHint(solution);
    if (wasLast) {
      ref.read(repositoryProvider)?.recordSkip(s.level, s.number, revealed: true).catchError((_) {});
      _failDaily(s);
      setState(() => _sheetVisible = true);
      await maybeRemindGuest(context, ref);
    }
  }

  Future<void> _skip() async {
    final s = ref.read(gameControllerProvider);
    if (s == null || _flying) return;
    _sound.play(Sfx.tap);
    if (s.phase != GamePhase.playing) {
      _goNext(s);
      return;
    }
    if (s.run != null) {
      _ctrl.skipChallenge();
      final now = ref.read(gameControllerProvider);
      if (now?.run?.kind == ChallengeKind.clock && !(now?.run?.over ?? true)) {
        _goNext(now!);
      } else {
        setState(() => _sheetVisible = true);
      }
      return;
    }
    final show = await _ctrl.whileHeld(() => showSkipDialog(context, s.mode));
    if (show == null || !mounted) return;
    ref.read(repositoryProvider)?.recordSkip(s.level, s.number, revealed: show).catchError((_) {});
    _failDaily(s);
    if (show) {
      await _reveal();
    } else {
      _goNext(s);
    }
  }

  Future<void> _reveal() async {
    final s = ref.read(gameControllerProvider);
    if (s == null) return;
    final solution = await ref.read(solutionProvider((s.level, s.number)).future);
    if (!mounted || solution == null) return;
    _ctrl.reveal(solution);
    setState(() => _sheetVisible = true);
    await maybeRemindGuest(context, ref);
  }

  Future<void> _revealAfterTimeUp() async {
    final s = ref.read(gameControllerProvider);
    if (s == null || s.phase != GamePhase.playing) return;
    ref.read(repositoryProvider)?.recordSkip(s.level, s.number, revealed: true).catchError((_) {});
    _failDaily(s);
    await _reveal();
  }

  void _goNext(GameState s) {
    _autoNext?.cancel();
    if (s.run case final run?) {
      setState(() {
        _sheetVisible = false;
        _runRecord = null;
        _runBest = null;
      });
      context.go(challengeLocation(run.kind, nextPlate: !run.over));
      return;
    }
    if (s.mode == GameMode.adventure) {
      setState(() {
        _sheetVisible = false;
        _stars = null;
      });
      unawaited(_nextStage(s));
      return;
    }
    if (s.mode == GameMode.daily) {
      _menu();
      return;
    }
    if (s.mode == GameMode.educational) {
      setState(() => _sheetVisible = false);
      _ctrl.clear();
      context.go('/play/learn');
      return;
    }
    setState(() => _sheetVisible = false);
    if (s.mode == GameMode.specific) {
      _ctrl.clear();
      context.go('/play/level?mode=${GameMode.specific.name}');
      return;
    }
    context.go(newGameLocation(mode: s.mode, level: s.level, exclude: s.number, practice: s.practice));
  }

  Future<void> _nextStage(GameState s) async {
    final progress = await ref.read(adventureProgressProvider.future);
    if (!mounted) return;
    final next = s.stage == null ? progress.focus : progress.nextAfter(s.stage!);
    if (next == null) {
      _ctrl.clear();
      context.go('/play/adventure');
      return;
    }
    context.go(
      newGameLocation(mode: GameMode.adventure, level: next.entry.level, number: next.entry.number, stage: next.number),
    );
  }

  void _menu() {
    _autoNext?.cancel();
    final s = ref.read(gameControllerProvider);
    if (s?.run case final run? when !run.recorded) {
      unawaited(recordChallengeRun(ref, run.abandon()));
    }
    setState(() {
      _sheetVisible = false;
      _stars = null;
    });
    _ctrl.clear();
    context.go(switch (s?.mode) {
      GameMode.adventure => '/play/adventure',
      GameMode.challenges => '/play/challenges',
      _ => '/play',
    });
  }

  void _act(bool Function() action) {
    final before = ref.read(gameControllerProvider)?.strip;
    final ok = action();
    final changed = !identical(before, ref.read(gameControllerProvider)?.strip);
    if (changed) {
      _sound.play(Sfx.link);
      _buzz();
    } else if (ok) {
      _sound.play(Sfx.tap);
    }
  }

  void _pick(Tok t) => _act(() => _ctrl.pick(t));

  void _drop(SignDrag drag, int pos) => _act(() => _ctrl.drop(drag, pos));

  void _replace(SignDrag drag, int index) => _act(() => _ctrl.dropOnSign(drag, index));

  void _dropOutside(SignDrag drag) {
    _ctrl.dropOutside(drag);
    _sound.play(Sfx.tap);
  }

  void _miss(SignDrag drag) {
    _sound.play(Sfx.error);
    _buzz(strong: true);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.l10n.dropNowhere), duration: const Duration(seconds: 2)));
  }

  void _remove() => _act(_ctrl.removeSelected);

  static const _keyTokens = <String, Tok>{
    '+': Tok.binary(BinOp.add),
    '-': Tok.binary(BinOp.sub),
    '*': Tok.binary(BinOp.mul),
    'x': Tok.binary(BinOp.mul),
    '/': Tok.binary(BinOp.div),
    '^': Tok.binary(BinOp.pow),
    '=': Tok.equals(),
    '(': Tok.open(Bracket.paren),
    ')': Tok.close(Bracket.paren),
    '|': Tok.open(Bracket.abs),
    '[': Tok.open(Bracket.floor),
    ']': Tok.close(Bracket.floor),
    '{': Tok.open(Bracket.ceil),
    '}': Tok.close(Bracket.ceil),
    '!': Tok.fact(),
    'r': Tok.prefix(UnOp.sqrt),
    'c': Tok.prefix(UnOp.cbrt),
    'n': Tok.prefix(UnOp.neg),
  };

  void _key(String ch) {
    final s = ref.read(gameControllerProvider);
    final t = _keyTokens[ch];
    if (s == null || t == null) return;
    final op = t.op;
    final ok = switch (op) {
      BinOp() => s.level.binary.contains(op),
      UnOp() => s.level.unary.contains(op),
      _ => true,
    };
    if (ok) _pick(t);
  }

  void _escape() {
    final s = ref.read(gameControllerProvider);
    if (s?.selection != null) {
      _ctrl.clearSelection();
    } else {
      _skip();
    }
  }

  void _showTree() {
    final l = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Eyebrow(l.treeTitle),
              const SizedBox(height: 8),
              SizedBox(
                height: math.min(380, MediaQuery.sizeOf(context).height * 0.55),
                child: Consumer(
                  builder: (context, ref, _) {
                    final s = ref.watch(gameControllerProvider);
                    if (s == null) return const SizedBox.shrink();
                    return TreeView(
                      state: s,
                      showValues: ref.watch(settingsProvider.select((x) => x.showLiveValues)),
                      hintGaps: _hintGaps(s),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(gameControllerProvider);
    ref.listen(gameControllerProvider.select((s) => s?.secondsLeft), (prev, next) {
      if (prev == 1 && next == 0) _sound.play(Sfx.timeUp);
      if (next != null && next > 0 && next <= 5 && prev != next) _sound.play(Sfx.tap);
    });
    ref.listen(settingsProvider.select((s) => s.showLiveValues), (_, on) {
      if (on) _ctrl.noteLiveValuesShown();
    });
    ref.listen(gameControllerProvider.select((s) => (s?.phase, s?.run?.over)), (prev, next) {
      final s = ref.read(gameControllerProvider);
      if (s?.run == null) return;
      if (next.$1 == GamePhase.revealed && prev?.$1 == GamePhase.playing) setState(() => _sheetVisible = true);
      if (next.$2 == true && prev?.$2 != true) _finishRun();
    });
    ref.listen(gameControllerProvider.select((s) => s?.phase), (_, phase) {
      if (phase != null && phase != GamePhase.playing && _inTutorial) {
        ref.read(settingsProvider.notifier).markTutorialDone();
      }
    });
    final l = context.l10n;

    if (state == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.account_tree_outlined, size: 48, color: context.bp.muted),
            const SizedBox(height: 12),
            Text(l.noGame, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            FilledButton(onPressed: () => context.go('/play'), child: Text(l.newGame)),
          ],
        ),
      );
    }

    final shortcuts = <ShortcutActivator, VoidCallback>{
      const SingleActivator(LogicalKeyboardKey.enter): _verify,
      const SingleActivator(LogicalKeyboardKey.numpadEnter): _verify,
      const SingleActivator(LogicalKeyboardKey.escape): _escape,
      const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _ctrl.moveCursor(-1),
      const SingleActivator(LogicalKeyboardKey.arrowRight): () => _ctrl.moveCursor(1),
      const SingleActivator(LogicalKeyboardKey.keyZ, control: true): _ctrl.undo,
      const SingleActivator(LogicalKeyboardKey.keyZ, meta: true): _ctrl.undo,
      const SingleActivator(LogicalKeyboardKey.keyH): _hint,
      const SingleActivator(LogicalKeyboardKey.backspace): _remove,
      const SingleActivator(LogicalKeyboardKey.delete): () => _act(_ctrl.removeAfterCursor),
      for (final ch in _keyTokens.keys) CharacterActivator(ch): () => _key(ch),
    };

    return CallbackShortcuts(
      bindings: shortcuts,
      child: Focus(
        focusNode: _focus,
        autofocus: true,
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) {
            if (!_focus.hasFocus && FocusManager.instance.primaryFocus?.context?.widget is! EditableText) {
              _focus.requestFocus();
            }
          },
          child: Stack(
            children: [
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, c) => c.maxWidth >= 1024 ? _desktop(context, state) : _mobile(context, state, c),
                ),
              ),
              if (_tutorialStep(state) case final step?)
                Positioned.fill(
                  child: CoachOverlay(step: step, onSkip: () => ref.read(settingsProvider.notifier).markTutorialDone()),
                ),
            ],
          ),
        ),
      ),
    );
  }

  bool get _inTutorial {
    final s = ref.read(gameControllerProvider);
    return s != null && s.number == tutorialNumber && ref.read(settingsProvider).hintsVisible;
  }

  Offset? _gapCenter(Strip strip, int digitGap) {
    for (var p = 0; p <= strip.length; p++) {
      if (strip.gapOf(p) == digitGap) return _slots.globalCenter(p);
    }
    return null;
  }

  CoachStep? _tutorialStep(GameState s) {
    final settings = ref.watch(settingsProvider);
    if (!settings.hintsVisible || s.number != tutorialNumber || s.phase != GamePhase.playing || s.paused) return null;
    final l = context.l10n;
    final strip = s.strip;
    const times = Tok.binary(BinOp.mul);
    const eq = Tok.equals();
    final signs = [
      for (final t in strip.tokens)
        if (!t.isDigit) t,
    ];
    final expected = [for (var g = 0; g < 3; g++) g < 2 ? times : eq];
    Tok? at(int gap) {
      for (var p = 0; p < strip.length; p++) {
        if (!strip.tokens[p].isDigit && strip.gapOf(p) == gap) return strip.tokens[p];
      }
      return null;
    }

    final placed = [for (var g = 0; g < 3; g++) at(g)];
    final onScript =
        signs.length == placed.whereType<Tok>().length &&
        [for (var g = 0; g < 3; g++) placed[g] == null || placed[g] == expected[g]].every((x) => x);
    if (!onScript) return CoachStep(text: l.tutorialOffScript);
    final carrying = s.selection is CarrySelection ? (s.selection as CarrySelection).tok : null;
    for (var g = 0; g < 3; g++) {
      if (placed[g] != null) continue;
      final want = expected[g];
      if (carrying == want) {
        return CoachStep(
          text: l.tutorialTapSlot(strip.digits[g], strip.digits[g + 1]),
          target: () => _gapCenter(strip, g),
          balloon: BalloonAt.below,
        );
      }
      final text = switch (g) {
        0 => l.tutorialTapGap(strip.digits[0], strip.digits[1]),
        1 => l.tutorialLinkThree,
        _ => l.tutorialEqualsGap,
      };
      return CoachStep(text: text, target: () => _paletteKeys.globalCenter(want), balloon: BalloonAt.above);
    }
    return CoachStep(text: l.tutorialVerify, target: () => _globalCenterOf(_verifyKey));
  }

  final _verifyKey = GlobalKey(debugLabel: 'verify');

  static Offset? _globalCenterOf(GlobalKey key) {
    final box = key.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(box.size.center(Offset.zero));
  }

  Set<int> _hintGaps(GameState state) {
    final rule = state.restriction;
    if (state.phase == GamePhase.playing && rule != null && rule.kind == RestrictionKind.equalsAt) {
      return {rule.gap!};
    }
    if (state.phase != GamePhase.playing || state.hintsUsed == 0 || state.solution == null) return const {};
    final h = HintInfo.from(state.number, state.solution!);
    return {h.equalsGap, if (state.hintsUsed >= 2) h.linkGap};
  }

  Set<int> _errorTokens(GameState state) {
    final id = state.verdict.result.error?.nodeId;
    if (id == null) return const {};
    return {...?state.strip.parsed.nodeTokens[id]};
  }

  Widget _strip(GameState state, {bool large = false}) {
    final playing = state.phase == GamePhase.playing && !state.paused;
    return Stack(
      alignment: Alignment.center,
      children: [
        PausedVeil(
          paused: state.paused,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: large ? 140 : 96),
            child: Center(
              child: StripView(
                strip: state.strip,
                selection: state.selection,
                geometry: _stripGeometry,
                slotGlobalCenter: _slots,
                enabled: playing,
                compact: !large && MediaQuery.sizeOf(context).width < 360,
                errorTokens: _errorTokens(state),
                hintGaps: _hintGaps(state),
                slotsFor: _ctrl.slotsFor,
                canReplace: _ctrl.canDropOnSign,
                onDrop: _drop,
                onReplace: _replace,
                onDropOutside: _dropOutside,
                onMiss: _miss,
                onTapSlot: (p) => _act(() => _ctrl.tapSlot(p)),
                onTapSign: (i) => _act(() => _ctrl.tapSign(i)),
                onRemoveSign: (i) => _act(() => _ctrl.removeAt(i)),
              ),
            ),
          ),
        ),
        if (state.paused) _PausedCard(onResume: _ctrl.resume, left: state.pauseLeft),
      ],
    );
  }

  Widget _tree(GameState state) => TreeView(
    state: state,
    showValues: ref.watch(settingsProvider.select((s) => s.showLiveValues)),
    hintGaps: _hintGaps(state),
  );

  Widget _palette(GameState state, {bool wide = false}) =>
      OperatorPalette(state: state, keys: _paletteKeys, onPick: _pick, wide: wide);

  Widget _formula(GameState state, {bool large = false}) {
    final live = ref.watch(settingsProvider.select((s) => s.showLiveValues));
    return FormulaPanel(latex: latexOf(state.board), large: large, footer: live ? _liveValues(context, state) : null);
  }

  Widget _sheet(GameState state) {
    final over = state.phase != GamePhase.playing;
    return IgnorePointer(
      ignoring: !(_sheetVisible && over),
      child: AnimatedSlide(
        offset: _sheetVisible && over ? Offset.zero : const Offset(0, 1.1),
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
        child: over
            ? ResultSheet(
                state: state,
                onMenu: _menu,
                onNext: () => _goNext(state),
                onShare: state.mode == GameMode.daily ? _shareDaily : null,
                onCopy: state.mode == GameMode.daily ? _copyDaily : null,
                stars: state.mode == GameMode.adventure && state.phase == GamePhase.solved ? _stars : null,
                runRecord: _runRecord,
                runBest: _runBest,
              )
            : const SizedBox.shrink(),
      ),
    );
  }

  Widget _actions(GameState state, {bool keys = false}) => _Actions(
    state: state,
    onUndo: _ctrl.undo,
    onSkip: _skip,
    onVerify: _verify,
    onRevealSolution: _revealAfterTimeUp,
    onHint: _hint,
    verifyKey: _verifyKey,
    showKeys: keys,
  );

  Widget _mobile(BuildContext context, GameState state, BoxConstraints c) {
    final medium = c.maxWidth >= 600;
    final content = Column(
      children: [
        _GameHeader(state: state, onTree: _showTree),
        const SizedBox(height: 12),
        _TimerBar(state: state, onPause: _ctrl.pause),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(top: 8, bottom: 12),
            children: [
              _strip(state, large: medium),
              const SizedBox(height: 8),
              _formula(state, large: medium),
              const SizedBox(height: 12),
              _Feedback(state: state, showHint: false),
              _palette(state, wide: medium),
            ],
          ),
        ),
        Padding(padding: const EdgeInsets.only(top: 8, bottom: 16), child: _actions(state)),
      ],
    );

    return Stack(
      children: [
        ContentWidth(
          maxWidth: medium ? 720 : 560,
          child: Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 0), child: content),
        ),
        PositionedDirectional(
          start: 0,
          end: 0,
          bottom: 0,
          child: ContentWidth(maxWidth: medium ? 720 : 560, child: _sheet(state)),
        ),
      ],
    );
  }

  Widget _desktop(BuildContext context, GameState state) {
    final l = context.l10n;
    final bp = context.bp;
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 16, 28, 16),
      child: Column(
        children: [
          _DesktopHeader(state: state, onPause: _ctrl.pause),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 780),
                          child: ListView(
                            children: [
                              _strip(state, large: true),
                              const SizedBox(height: 10),
                              _formula(state, large: true),
                              const SizedBox(height: 14),
                              _Feedback(state: state, showHint: false),
                              _palette(state, wide: true),
                              const SizedBox(height: 16),
                              _actions(state, keys: true),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: 0,
                        end: 0,
                        bottom: 0,
                        child: ContentWidth(maxWidth: 780, child: _sheet(state)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                SizedBox(
                  width: 340,
                  child: Container(
                    decoration: BoxDecoration(border: Border.all(color: bp.lineSoft)),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Eyebrow(l.treeTitle, opacity: 0.6),
                        const SizedBox(height: 8),
                        Expanded(child: _tree(state)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget? _liveValues(BuildContext context, GameState state) {
  final bp = context.bp;
  final t = Theme.of(context).textTheme;
  final sep = context.decimalSeparator;
  final board = state.board;
  final eval = state.verdict;
  final values = eval.result.values;
  final eq = board.eqGap;
  String show(int id) => values[id]?.display(decimalSeparator: sep) ?? '?';
  final String text;
  Color color = bp.muted;
  var done = false;
  if (eq != null && eq + 1 < board.blocks.length) {
    final l = values[board.blocks[eq].id], r = values[board.blocks[eq + 1].id];
    if (l == null || r == null) return null;
    final equal = l.equals(r);
    text = '${show(board.blocks[eq].id)} ${equal ? '=' : '≠'} ${show(board.blocks[eq + 1].id)}';
    if (state.strip.isComplete) {
      color = equal && eval.isTrue ? bp.ok : bp.danger;
      done = equal && eval.isTrue;
    }
  } else {
    if (board.blocks.every((b) => b is Leaf)) return null;
    final parts = [
      for (final b in board.blocks)
        if (values[b.id] != null) show(b.id),
    ];
    if (parts.length < 2) return null;
    text = parts.join('   ');
  }
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: t.titleSmall?.copyWith(color: color, fontWeight: FontWeight.w600),
          ),
        ),
        if (done) ...[const SizedBox(width: 6), Icon(Icons.check, size: 18, color: color)],
      ],
    ),
  );
}

String _subtitle(BuildContext context, GameState s) {
  final l = context.l10n;
  final parts = [
    if (s.practice) l.practiceShort else s.mode.label(l).toLowerCase(),
    if (s.stage != null) l.adventureStage(s.stage!).toLowerCase(),
    s.level.label(l).toLowerCase(),
    // The lives / step badge sits on the title line (see [_RunBadge]); the
    // subtitle ellipsizes on narrow phones and used to swallow them.
    if (s.run case final run?) l.runPlates(run.solved),
  ];
  return parts.join(' · ');
}

/// Lives of a restricted run (hearts) or the ladder step of a clock run.
/// Drawn with icons, not ♥ glyphs, so it renders with every typeface.
class _RunBadge extends StatelessWidget {
  const _RunBadge({required this.run, this.size = 16});
  final ChallengeRun run;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bp = context.bp;
    final t = Theme.of(context).textTheme;
    if (run.kind == ChallengeKind.clock) {
      return Text(l.runStep(run.step + 1).toUpperCase(), style: t.labelLarge?.copyWith(fontWeight: FontWeight.w600));
    }
    final total = math.max(ChallengeRun.startLives, run.lives);
    return Semantics(
      label: l.runLives(run.lives),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < total; i++)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                child: Icon(
                  i < run.lives ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(i < run.lives),
                  size: size,
                  color: i < run.lives ? bp.danger : bp.muted,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

String ruleText(Restriction r, List<int> digits, AppLocalizations l) => switch (r.kind) {
  RestrictionKind.forbid => l.ruleForbid(_opLabel(r.op!)),
  RestrictionKind.require => l.ruleRequire(_opLabel(r.op!)),
  RestrictionKind.equalsAt => l.ruleEqualsAt(digits[r.gap!], digits[r.gap! + 1]),
};

String _opLabel(Enum op) => switch (op) {
  BinOp() => op.label,
  UnOp() => op.label,
  _ => op.name,
};

class _GameHeader extends StatelessWidget {
  const _GameHeader({required this.state, required this.onTree});
  final GameState state;
  final VoidCallback onTree;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      children: [
        const BrandHome(logoSize: 30, wordmark: false),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        '${context.l10n.infoNumber} ${state.number}',
                        maxLines: 1,
                        style: t.titleMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 1),
                      ),
                    ),
                  ),
                  if (state.run case final run?) ...[const SizedBox(width: 10), _RunBadge(run: run)],
                ],
              ),
              Text(
                _subtitle(context, state),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.bodySmall?.copyWith(color: context.bp.muted),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        BoxIconButton(icon: Icons.account_tree_outlined, tooltip: context.l10n.showTree, size: 40, onPressed: onTree),
        const SizedBox(width: 8),
        const LiveValuesToggle(size: 40),
        const SizedBox(width: 8),
        const SoundToggle(size: 40),
      ],
    );
  }
}

class _DesktopHeader extends ConsumerWidget {
  const _DesktopHeader({required this.state, required this.onPause});
  final GameState state;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final bp = context.bp;
    final t = Theme.of(context).textTheme;
    final points = ref.watch(profileProvider).value?.totalPoints;
    Widget cell(String label, String value) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: BorderDirectional(start: BorderSide(color: bp.lineSoft)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Eyebrow(label, opacity: 0.6),
          Text(value, style: t.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
    return Row(
      children: [
        const BrandHome(),
        const SizedBox(width: 16),
        cell(l.infoNumber, state.number),
        cell(l.infoDigits, '\u2066${state.board.digits.join(' · ')}\u2069'),
        cell(l.infoMode, state.mode.label(l).toUpperCase()),
        cell(l.infoLevel, state.level.label(l).toUpperCase()),
        if (state.stage != null) cell(l.adventureTrail, l.adventureStage(state.stage!).toUpperCase()),
        if (state.run case final run?)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: BorderDirectional(start: BorderSide(color: bp.lineSoft)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Eyebrow(l.runPlates(run.solved).toUpperCase(), opacity: 0.6),
                _RunBadge(run: run, size: 18),
              ],
            ),
          ),
        const SizedBox(width: 16),
        Expanded(
          child: _TimerBar(state: state, onPause: onPause),
        ),
        const SizedBox(width: 16),
        if (points != null && state.run == null)
          Tooltip(
            message: l.helpScoringTitle,
            child: InkWell(
              onTap: () => showHelp(context, tab: HelpTab.scoring),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                child: Text(l.pointsShort(points), style: t.labelLarge),
              ),
            ),
          ),
        const SizedBox(width: 12),
        const LiveValuesToggle(),
        const SizedBox(width: 8),
        const LanguageButton(),
        const SizedBox(width: 8),
        const AccountButton(),
        const SizedBox(width: 8),
        const SoundToggle(),
      ],
    );
  }
}

class _TimerBar extends StatelessWidget {
  const _TimerBar({required this.state, required this.onPause});
  final GameState state;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bp = context.bp;
    final t = Theme.of(context).textTheme;
    final frac = (state.secondsLeft / state.clockLength).clamp(0.0, 1.0);
    if (state.untimed) {
      return Row(
        children: [
          Icon(state.practice ? Icons.all_inclusive : Icons.timer_outlined, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              state.practice ? l.practiceTimer : l.dailyTimer,
              style: t.labelMedium?.copyWith(color: bp.muted),
            ),
          ),
          Text(Daily.formatSeconds(state.elapsed), style: t.labelMedium),
        ],
      );
    }
    final low = state.secondsLeft <= 10;
    final last = !state.timeUp && state.secondsLeft <= 5;
    final canPause = state.canPause && !state.pauseUsed && state.phase == GamePhase.playing && !state.timeUp;
    final announce = state.secondsLeft == 10 || state.secondsLeft == 5 || state.timeUp;
    return Row(
      children: [
        Icon(
          state.timeUp ? Icons.timer_off_outlined : (low ? Icons.warning_amber_rounded : Icons.timer_outlined),
          size: 18,
          color: low ? bp.accent : bp.ink,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 4,
            color: bp.lineSoft,
            alignment: AlignmentDirectional.centerStart,
            child: AnimatedFractionallySizedBox(
              duration: const Duration(milliseconds: 900),
              widthFactor: frac,
              child: Container(color: low ? bp.accent : bp.ink),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Semantics(
          liveRegion: announce,
          label: state.timeUp ? l.timeUp : l.secondsLeftA11y(state.secondsLeft),
          child: ExcludeSemantics(
            child: AnimatedScale(
              scale: last && state.secondsLeft.isOdd ? 1.25 : 1,
              duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 250),
              child: Text(
                state.timeUp
                    ? l.timeUp
                    : (last
                          ? '${state.secondsLeft}…'
                          : state.clockLength > 60
                          ? '${state.secondsLeft ~/ 60}:${(state.secondsLeft % 60).toString().padLeft(2, '0')}'
                          : '${state.secondsLeft}s'),
                style: t.labelMedium?.copyWith(
                  color: state.timeUp || low ? bp.accent : bp.ink,
                  fontWeight: low ? FontWeight.w700 : null,
                ),
              ),
            ),
          ),
        ),
        if (state.canPause) ...[
          const SizedBox(width: 8),
          Tooltip(
            message: l.pause,
            child: InkWell(
              onTap: canPause ? onPause : null,
              child: Opacity(
                opacity: canPause || state.paused ? 1 : 0.4,
                child: Container(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(border: Border.all(color: bp.line)),
                  child: Row(
                    children: [
                      Icon(Icons.pause, size: 16, semanticLabel: l.pause),
                      const SizedBox(width: 4),
                      Text(
                        '${state.paused ? (state.pauseLeft ?? Level.pauseSeconds) : Level.pauseSeconds}s',
                        style: t.labelMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Feedback extends StatelessWidget {
  const _Feedback({required this.state, required this.showHint});
  final GameState state;

  final bool showHint;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bp = context.bp;
    final t = Theme.of(context).textTheme;
    final v = state.verdict;

    Widget banner(IconData icon, String title, String body, Color color) => Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: color),
            color: color.withValues(alpha: 0.12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title.isNotEmpty)
                      Text(
                        title,
                        style: t.labelLarge?.copyWith(fontWeight: FontWeight.w700, color: color),
                      ),
                    Text(body, style: t.bodySmall?.copyWith(height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (state.phase != GamePhase.playing) return const SizedBox.shrink();
    final rule = state.restriction;
    if (rule != null && state.ruleBroken) {
      return _Shake(child: banner(Icons.rule, l.ruleBroken, ruleText(rule, state.board.digits, l), bp.danger));
    }
    final other = _other(context, state, v, banner);
    if (rule == null) return other;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [banner(Icons.rule, l.ruleTitle, ruleText(rule, state.board.digits, l), bp.accent), other],
    );
  }

  Widget _other(
    BuildContext context,
    GameState state,
    Verdict v,
    Widget Function(IconData, String, String, Color) banner,
  ) {
    final l = context.l10n;
    final bp = context.bp;
    final sep = context.decimalSeparator;
    final error = v.result.error;
    if (error != null) {
      final (title, body) = evalErrorText(error, state.level, l, sep);
      return banner(Icons.error_outline, title, body, bp.danger);
    }
    if (state.wrongAttempt && v.left != null && v.right != null) {
      return _Shake(
        child: banner(
          Icons.close,
          l.wrongTitle,
          l.wrongBody(v.left!.display(decimalSeparator: sep), v.right!.display(decimalSeparator: sep)),
          bp.danger,
        ),
      );
    }
    if (state.hintsUsed > 0 && state.solution != null) {
      final h = HintInfo.from(state.number, state.solution!);
      final d = state.board.digits;
      final lines = [
        l.hintEquals(d[h.equalsGap], d[h.equalsGap + 1]),
        if (state.hintsUsed >= 2)
          (h.linkGrouped ? l.hintLinkGrouped : l.hintLink)(d[h.linkGap], d[h.linkGap + 1], h.linkOp.label),
      ];
      return banner(Icons.lightbulb_outline, l.hintTitle(state.hintsUsed), lines.join('\n'), bp.accent);
    }
    if (state.alreadySolved && state.strip.signCount == 0) {
      return banner(Icons.info_outline, '', l.alreadySolved, bp.accent);
    }
    if (showHint && state.strip.signCount == 0 && state.selection == null) {
      return banner(Icons.touch_app_outlined, '', l.hintStart, bp.ink);
    }
    return const SizedBox.shrink();
  }
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.state,
    required this.onUndo,
    required this.onSkip,
    required this.onVerify,
    required this.onRevealSolution,
    required this.onHint,
    this.verifyKey,
    this.showKeys = false,
  });

  final GameState state;
  final VoidCallback onUndo;
  final VoidCallback onSkip;
  final VoidCallback onVerify;
  final VoidCallback onRevealSolution;
  final VoidCallback onHint;
  final Key? verifyKey;
  final bool showKeys;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final v = state.verdict;
    final playing = state.phase == GamePhase.playing && !state.paused;
    final String verifyLabel;
    final bool canVerify;
    final issues = state.strip.parsed.issues;
    if (issues.isNotEmpty) {
      final first = issues.firstWhere((i) => i.kind != StripIssueKind.missingEquals, orElse: () => issues.first);
      final sign = first.at < state.strip.length ? state.strip.tokens[first.at].symbol() : '';
      verifyLabel = switch (first.kind) {
        StripIssueKind.missingSign => l.verifyMissingSign,
        StripIssueKind.unclosed => l.verifyUnclosed(sign),
        StripIssueKind.strayClose => l.verifyStray(sign),
        StripIssueKind.missingEquals => l.verifyMissingEquals,
      };
      canVerify = false;
    } else if (!v.result.ok) {
      verifyLabel = l.fixError;
      canVerify = false;
    } else {
      verifyLabel = showKeys ? '${l.verify} · Enter' : l.verify;
      canVerify = playing;
    }
    final timeUp = state.timeUp && playing && state.run == null;
    final verify = FilledButton(
      key: verifyKey,
      onPressed: canVerify ? onVerify : null,
      child: FittedBox(child: Text(verifyLabel)),
    );
    return LayoutBuilder(
      builder: (context, c) {
        final narrow = c.maxWidth < 360;
        final row = Row(
          children: [
            BoxIconButton(
              icon: Icons.undo,
              tooltip: l.undo,
              size: 48,
              onPressed: playing && state.canUndo ? onUndo : null,
            ),
            const SizedBox(width: 8),
            if (!state.isChallenge) ...[
              _HintButton(state: state, onPressed: onHint, showKey: showKeys),
              const SizedBox(width: 8),
            ],
            Expanded(
              flex: 2,
              child: timeUp
                  ? OutlinedButton(
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8)),
                      onPressed: onRevealSolution,
                      child: FittedBox(child: Text(l.seeSolutionShort)),
                    )
                  : OutlinedButton(
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8)),
                      onPressed: state.phase == GamePhase.playing ? onSkip : null,
                      child: FittedBox(
                        child: Text(switch (state.run?.kind) {
                          ChallengeKind.clock => l.runSkip(ChallengeRun.skipPenalty),
                          ChallengeKind.restricted => l.runSkipLife,
                          null => showKeys ? '${l.skip} · Esc' : l.skip,
                        }),
                      ),
                    ),
            ),
            if (!narrow) ...[const SizedBox(width: 8), Expanded(flex: 3, child: verify)],
          ],
        );
        if (!narrow) return row;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            row,
            const SizedBox(height: 8),
            SizedBox(height: 44, child: verify),
          ],
        );
      },
    );
  }
}

class _PausedCard extends StatelessWidget {
  const _PausedCard({required this.onResume, required this.left});
  final VoidCallback onResume;
  final int? left;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bp = context.bp;
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bp.panel,
        border: Border.all(color: bp.line),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            left == null ? l.pausedTitle : '${l.pausedTitle} · ${left}s',
            style: t.titleMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 2),
          ),
          const SizedBox(height: 4),
          Text(l.pausedBody, style: t.bodySmall?.copyWith(color: bp.muted)),
          const SizedBox(height: 12),
          FilledButton.icon(onPressed: onResume, icon: const Icon(Icons.play_arrow), label: Text(l.resume)),
        ],
      ),
    );
  }
}

class _HintButton extends StatelessWidget {
  const _HintButton({required this.state, required this.onPressed, this.showKey = false});
  final GameState state;
  final VoidCallback onPressed;
  final bool showKey;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bp = context.bp;
    final left = 3 - state.hintsUsed;
    final tooltip = state.hintsUsed == 2 ? l.hintTooltipReveal : l.hintTooltip(state.hintsUsed + 1);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        BoxIconButton(
          icon: Icons.lightbulb_outline,
          tooltip: showKey ? '$tooltip · H' : tooltip,
          size: 48,
          onPressed: state.canHint ? onPressed : null,
        ),
        if (state.phase == GamePhase.playing)
          PositionedDirectional(
            end: -4,
            top: -4,
            child: IgnorePointer(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                color: left > 0 ? bp.ink : bp.faint,
                child: Text('$left', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: bp.onInk)),
              ),
            ),
          ),
      ],
    );
  }
}

class _Shake extends StatelessWidget {
  const _Shake({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 420),
      builder: (context, t, child) {
        final dx = math.sin(t * math.pi * 6) * 8 * (1 - t);
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: child,
    );
  }
}
