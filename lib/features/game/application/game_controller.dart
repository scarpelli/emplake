import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/prefs.dart';
import '../domain/adventure.dart';
import '../domain/board.dart';
import '../domain/challenge.dart';
import '../domain/evaluator.dart';
import '../domain/expr.dart';
import '../domain/level.dart';
import '../domain/rules.dart';
import '../domain/solution_codec.dart';
import '../domain/strip.dart';

enum GameMode { educational, random, specific, challenges, adventure, daily }

enum GamePhase { playing, solved, revealed }

enum SaveStatus { none, saving, savedNew, savedReplay, failed }

sealed class Selection {
  const Selection();
}

class SlotSelection extends Selection {
  const SlotSelection(this.pos);
  final int pos;

  @override
  bool operator ==(Object other) => other is SlotSelection && other.pos == pos;
  @override
  int get hashCode => pos.hashCode;
}

class SignSelection extends Selection {
  const SignSelection(this.index);
  final int index;

  @override
  bool operator ==(Object other) => other is SignSelection && other.index == index;
  @override
  int get hashCode => index.hashCode + 7;
}

class CarrySelection extends Selection {
  const CarrySelection(this.tok);
  final Tok tok;

  @override
  bool operator ==(Object other) => other is CarrySelection && other.tok == tok;
  @override
  int get hashCode => tok.hashCode + 13;
}

sealed class SignDrag {
  const SignDrag();
}

class PaletteDrag extends SignDrag {
  const PaletteDrag(this.tok);
  final Tok tok;
}

class PlacedDrag extends SignDrag {
  const PlacedDrag(this.index);
  final int index;
}

class GameState {
  const GameState({
    required this.mode,
    required this.level,
    required this.strip,
    this.history = const [],
    this.selection,
    required this.secondsLeft,
    this.elapsed = 0,
    this.pauseUsed = false,
    this.paused = false,
    this.pauseLeft,
    this.phase = GamePhase.playing,
    this.wrongAttempt = false,
    this.alreadySolved = false,
    this.solvedInTime = true,
    this.pointsEarned = 0,
    this.totalPoints,
    this.saveStatus = SaveStatus.none,
    this.solution,
    this.hintsUsed = 0,
    this.sawLiveValues = true,
    this.streakUsed = 0,
    this.practice = false,
    this.run,
    this.restriction,
    this.stage,
    this.totalSeconds,
    this.ruleBroken = false,
  });

  final GameMode mode;
  final Level level;
  final Strip strip;
  final List<Strip> history;

  Board get board => strip.board;
  final Selection? selection;

  final int secondsLeft;
  final int elapsed;

  final bool pauseUsed;
  final bool paused;

  final int? pauseLeft;

  final GamePhase phase;

  final bool wrongAttempt;

  final bool alreadySolved;

  final bool solvedInTime;
  final int pointsEarned;
  final int? totalPoints;
  final SaveStatus saveStatus;

  final String? solution;

  final int hintsUsed;

  final bool sawLiveValues;

  final int streakUsed;

  final bool practice;

  final ChallengeRun? run;

  final Restriction? restriction;

  final int? stage;

  final int? totalSeconds;

  final bool ruleBroken;

  bool get isChallenge => run != null;

  OpRules get rules => restriction?.rulesFor(level) ?? level;

  int get clockLength => totalSeconds ?? level.seconds;

  /// Practice, the plate of the day and the first stages of the Adventure run
  /// a stopwatch instead of a countdown: the time is measured but never runs out.
  bool get untimed =>
      practice || mode == GameMode.daily || (mode == GameMode.adventure && AdventureProgress.isUntimed(stage));

  /// Seconds left as far as scoring goes. Untimed plates still reward speed:
  /// the bonus shrinks against the level clock but the plate never expires.
  int get scoringSecondsLeft => untimed ? (clockLength - elapsed).clamp(0, clockLength) : secondsLeft;

  bool get canHint => phase == GamePhase.playing && !paused && hintsUsed < 3 && !isChallenge;
  bool get canPause => !isChallenge && !untimed;

  Score get score => level.score(
    secondsLeft: scoringSecondsLeft,
    inTime: solvedInTime,
    hints: hintsUsed,
    blind: !sawLiveValues,
    streak: streakUsed,
  );

  String get number => strip.number;
  bool get timeUp => !untimed && secondsLeft <= 0;
  bool get canUndo => history.isNotEmpty && phase == GamePhase.playing;

  Verdict get verdict => board.verdict(rules);

  GameState copyWith({
    Strip? strip,
    List<Strip>? history,
    Selection? selection,
    bool clearSelection = false,
    int? secondsLeft,
    int? elapsed,
    bool? pauseUsed,
    bool? paused,
    int? pauseLeft,
    bool clearPauseLeft = false,
    GamePhase? phase,
    bool? wrongAttempt,
    bool? solvedInTime,
    int? pointsEarned,
    int? totalPoints,
    SaveStatus? saveStatus,
    int? hintsUsed,
    bool? sawLiveValues,
    int? streakUsed,
    String? solution,
    ChallengeRun? run,
    bool? ruleBroken,
  }) => GameState(
    mode: mode,
    level: level,
    strip: strip ?? this.strip,
    history: history ?? this.history,
    selection: clearSelection ? null : (selection ?? this.selection),
    secondsLeft: secondsLeft ?? this.secondsLeft,
    elapsed: elapsed ?? this.elapsed,
    pauseUsed: pauseUsed ?? this.pauseUsed,
    paused: paused ?? this.paused,
    pauseLeft: clearPauseLeft ? null : (pauseLeft ?? this.pauseLeft),
    phase: phase ?? this.phase,
    wrongAttempt: wrongAttempt ?? this.wrongAttempt,
    alreadySolved: alreadySolved,
    solvedInTime: solvedInTime ?? this.solvedInTime,
    pointsEarned: pointsEarned ?? this.pointsEarned,
    totalPoints: totalPoints ?? this.totalPoints,
    saveStatus: saveStatus ?? this.saveStatus,
    solution: solution ?? this.solution,
    hintsUsed: hintsUsed ?? this.hintsUsed,
    sawLiveValues: sawLiveValues ?? this.sawLiveValues,
    streakUsed: streakUsed ?? this.streakUsed,
    practice: practice,
    run: run ?? this.run,
    restriction: restriction,
    stage: stage,
    totalSeconds: totalSeconds,
    ruleBroken: ruleBroken ?? this.ruleBroken,
  );

  Map<String, dynamic> toJson() => {
    'mode': mode.name,
    'level': level.name,
    'strip': strip.toJson(),
    'history': [for (final b in history.reversed.take(30).toList().reversed) b.toJson()],
    'secondsLeft': secondsLeft,
    'elapsed': elapsed,
    'pauseUsed': pauseUsed,
    'phase': phase.name,
    'alreadySolved': alreadySolved,
    'solvedInTime': solvedInTime,
    'pointsEarned': pointsEarned,
    if (totalPoints != null) 'totalPoints': totalPoints,
    'saveStatus': saveStatus.name,
    'solution': ?solution,
    'hints': hintsUsed,
    'sawLive': sawLiveValues,
    'streakUsed': streakUsed,
    'practice': practice,
    if (run != null) 'run': run!.toJson(),
    if (restriction != null) 'rule': restriction!.encode(),
    'stage': ?stage,
    'total': ?totalSeconds,
  };

  factory GameState.fromJson(Map<String, dynamic> j) {
    var phase = GamePhase.values.byName(j['phase'] as String);
    var run = j['run'] == null ? null : ChallengeRun.fromJson((j['run'] as Map).cast<String, dynamic>());
    if (run != null && !run.over) {
      run = run.abandon();
      if (phase == GamePhase.playing) phase = GamePhase.revealed;
    }
    var save = SaveStatus.values.byName(j['saveStatus'] as String? ?? 'none');
    if (save == SaveStatus.saving) save = SaveStatus.failed;
    return GameState(
      mode: GameMode.values.byName(j['mode'] as String),
      level: Level.values.byName(j['level'] as String),
      strip: Strip.fromJson(((j['strip'] ?? j['board']) as Map).cast<String, dynamic>()),
      history: [
        for (final b in (j['history'] as List? ?? const [])) Strip.fromJson((b as Map).cast<String, dynamic>()),
      ],
      secondsLeft: j['secondsLeft'] as int,
      elapsed: j['elapsed'] as int? ?? 0,
      pauseUsed: j['pauseUsed'] as bool? ?? false,
      paused: phase == GamePhase.playing,
      phase: phase,
      alreadySolved: j['alreadySolved'] as bool? ?? false,
      solvedInTime: j['solvedInTime'] as bool? ?? true,
      pointsEarned: j['pointsEarned'] as int? ?? 0,
      totalPoints: j['totalPoints'] as int?,
      saveStatus: save,
      solution: j['solution'] as String?,
      hintsUsed: j['hints'] as int? ?? 0,
      sawLiveValues: j['sawLive'] as bool? ?? true,
      streakUsed: j['streakUsed'] as int? ?? 0,
      practice: j['practice'] as bool? ?? false,
      run: run,
      restriction: j['rule'] == null ? null : Restriction.decode(j['rule'] as String),
      stage: j['stage'] as int?,
      totalSeconds: j['total'] as int?,
    );
  }
}

enum CheckResult { notReady, error, wrong, ruleBroken, right }

class GameController extends Notifier<GameState?> {
  Timer? _timer;

  @override
  GameState? build() {
    ref.onDispose(() => _timer?.cancel());
    final raw = ref.read(sharedPreferencesProvider).getString(PrefKeys.game);
    GameState? restored;
    if (raw != null) {
      try {
        restored = GameState.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {
        restored = null;
      }
    }
    _ensureTimer();
    return restored;
  }

  @override
  set state(GameState? value) {
    super.state = value;
    final prefs = ref.read(sharedPreferencesProvider);
    if (value == null) {
      prefs.remove(PrefKeys.game);
    } else {
      prefs.setString(PrefKeys.game, jsonEncode(value.toJson()));
    }
  }

  void _ensureTimer() {
    _timer ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  int _holds = 0;

  bool _away = false;

  Future<T> whileHeld<T>(Future<T> Function() show) async {
    _holds++;
    try {
      return await show();
    } finally {
      _holds--;
    }
  }

  void setAway(bool away) => _away = away;

  void _tick() {
    final s = state;
    if (s == null || s.phase != GamePhase.playing || _holds > 0 || _away) return;
    if (s.paused) {
      if (s.pauseLeft == null) return;
      final left = s.pauseLeft! - 1;
      state = left <= 0 ? s.copyWith(paused: false, clearPauseLeft: true) : s.copyWith(pauseLeft: left);
      return;
    }
    final next = s.copyWith(
      elapsed: s.elapsed + 1,
      secondsLeft: s.untimed ? s.secondsLeft : (s.secondsLeft > 0 ? s.secondsLeft - 1 : 0),
    );
    if (next.run != null && next.secondsLeft <= 0) {
      _losePlate(next, next.run!.timeUp());
      return;
    }
    state = next;
  }

  void start({
    required GameMode mode,
    required Level level,
    required String number,
    bool alreadySolved = false,
    bool liveValues = true,
    bool practice = false,
    int? stage,
    ChallengeRun? run,
    Restriction? restriction,
    String? solution,
  }) {
    _ensureTimer();
    final clock = run?.kind == ChallengeKind.clock;
    state = GameState(
      mode: mode,
      level: level,
      strip: Strip.start(number),
      secondsLeft: clock ? run!.clock : level.seconds,
      totalSeconds: clock ? ChallengeRun.clockStart : null,
      alreadySolved: alreadySolved,
      sawLiveValues: liveValues,
      practice: practice,
      stage: stage,
      run: run,
      restriction: restriction,
      solution: solution,
    );
  }

  void _losePlate(GameState s, ChallengeRun run) {
    var strip = s.strip;
    if (s.solution != null) {
      try {
        strip = Strip.fromBoard(SolutionCodec.decode(s.number, s.solution!));
      } on FormatException {
        strip = s.strip;
      }
    }
    state = s.copyWith(
      strip: strip,
      history: identical(strip, s.strip) ? null : [...s.history, s.strip],
      phase: GamePhase.revealed,
      clearSelection: true,
      wrongAttempt: false,
      ruleBroken: false,
      run: run,
    );
  }

  void skipChallenge() {
    final s = _editable;
    if (s == null || s.run == null) return;
    _losePlate(s, s.run!.skip(secondsLeft: s.secondsLeft));
  }

  void markRunRecorded() {
    final s = state;
    if (s?.run == null) return;
    state = s!.copyWith(run: s.run!.markRecorded());
  }

  void noteLiveValuesShown() {
    final s = state;
    if (s == null || s.sawLiveValues || s.phase != GamePhase.playing) return;
    state = s.copyWith(sawLiveValues: true);
  }

  void useHint(String solution) {
    final s = state;
    if (s == null || !s.canHint) return;
    final next = s.hintsUsed + 1;
    state = s.copyWith(hintsUsed: next, solution: solution, wrongAttempt: false);
    if (next >= 3) reveal(solution);
  }

  void clear() => state = null;

  GameState? get _editable {
    final s = state;
    if (s == null || s.phase != GamePhase.playing || s.paused) return null;
    return s;
  }

  void _commit(GameState s, Strip next, {Selection? select}) {
    state = s.copyWith(
      strip: next,
      history: [...s.history, s.strip],
      selection: select,
      clearSelection: select == null,
      wrongAttempt: false,
      ruleBroken: false,
    );
  }

  bool _allowed(GameState s, Tok t) {
    final op = t.op;
    if (op is BinOp) return s.rules.binary.contains(op);
    if (op is UnOp) return s.rules.unary.contains(op);
    return true;
  }

  Strip? _result(GameState s, SignDrag drag, int pos) => switch (drag) {
    PaletteDrag(:final tok) => _allowed(s, tok) ? s.strip.place(tok, pos) : null,
    PlacedDrag(:final index) => s.strip.move(index, pos),
  };

  int _landedAt(Strip before, Strip after, SignDrag drag, int pos) {
    for (var i = 0; i < after.length; i++) {
      if (i >= before.length || after.tokens[i] != before.tokens[i]) return i;
    }
    return switch (drag) {
      PlacedDrag(:final index) => pos > index ? pos - 1 : pos,
      _ => pos,
    };
  }

  bool canDrop(SignDrag drag, int pos) {
    final s = _editable;
    return s != null && _result(s, drag, pos) != null;
  }

  List<int> slotsFor(SignDrag drag) {
    final s = _editable;
    if (s == null) return const [];
    return [
      for (var p = 0; p <= s.strip.length; p++)
        if (_result(s, drag, p) != null) p,
    ];
  }

  bool drop(SignDrag drag, int pos) {
    final s = _editable;
    if (s == null) return false;
    final next = _result(s, drag, pos);
    if (next == null) return false;
    _commit(s, next);
    return true;
  }

  bool canDropOnSign(SignDrag drag, int index) {
    final s = _editable;
    if (s == null || drag is! PaletteDrag || !_allowed(s, drag.tok)) return false;
    return s.strip.replace(index, drag.tok) != null;
  }

  bool dropOnSign(SignDrag drag, int index) {
    final s = _editable;
    if (s == null || drag is! PaletteDrag || !_allowed(s, drag.tok)) return false;
    final next = s.strip.replace(index, drag.tok);
    if (next == null) return false;
    _commit(s, next);
    return true;
  }

  void dropOutside(SignDrag drag) {
    final s = _editable;
    if (s == null || drag is! PlacedDrag) return;
    _commit(s, s.strip.remove(drag.index));
  }

  bool tapSlot(int pos) {
    final s = _editable;
    if (s == null) return false;
    final sel = s.selection;
    final drag = switch (sel) {
      CarrySelection(:final tok) => PaletteDrag(tok),
      SignSelection(:final index) => PlacedDrag(index),
      _ => null,
    };
    if (drag != null) {
      final next = _result(s, drag, pos);
      if (next != null) {
        _commit(s, next);
        return true;
      }
      if (sel is SignSelection) {
        state = s.copyWith(selection: SlotSelection(pos));
        return true;
      }
      return false;
    }
    state = s.selection == SlotSelection(pos)
        ? s.copyWith(clearSelection: true)
        : s.copyWith(selection: SlotSelection(pos));
    return true;
  }

  bool tapSign(int index) {
    final s = _editable;
    if (s == null || index < 0 || index >= s.strip.length || s.strip.tokens[index].isDigit) return false;
    if (s.selection case CarrySelection(:final tok)) {
      if (dropOnSign(PaletteDrag(tok), index)) return true;
    }
    state = s.selection == SignSelection(index)
        ? s.copyWith(clearSelection: true)
        : s.copyWith(selection: SignSelection(index));
    return true;
  }

  bool pick(Tok tok) {
    final s = _editable;
    if (s == null || !_allowed(s, tok)) return false;
    switch (s.selection) {
      case SlotSelection(:final pos):
        final next = s.strip.place(tok, pos);
        if (next == null) return false;
        final at = _landedAt(s.strip, next, PaletteDrag(tok), pos);
        _commit(s, next, select: SlotSelection(at + 1));
        return true;
      case SignSelection(:final index):
        final next = s.strip.replace(index, tok);
        if (next == null) return false;
        _commit(s, next, select: SignSelection(index));
        return true;
      default:
        final carry = CarrySelection(tok);
        state = s.selection == carry ? s.copyWith(clearSelection: true) : s.copyWith(selection: carry);
        return true;
    }
  }

  void clearSelection() {
    final s = state;
    if (s == null || s.selection == null) return;
    state = s.copyWith(clearSelection: true);
  }

  void moveCursor(int delta) {
    final s = _editable;
    if (s == null) return;
    final from = switch (s.selection) {
      SlotSelection(:final pos) => pos,
      SignSelection(:final index) => delta > 0 ? index + 1 : index,
      _ => delta > 0 ? -1 : s.strip.length + 1,
    };
    final pos = (from + delta).clamp(0, s.strip.length);
    state = s.copyWith(selection: SlotSelection(pos));
  }

  bool removeSelected() {
    final s = _editable;
    if (s == null) return false;
    switch (s.selection) {
      case SignSelection(:final index):
        _commit(s, s.strip.remove(index), select: SlotSelection(index));
        return true;
      case SlotSelection(:final pos) when pos > 0 && !s.strip.tokens[pos - 1].isDigit:
        _commit(s, s.strip.remove(pos - 1), select: SlotSelection(pos - 1));
        return true;
      default:
        return false;
    }
  }

  bool removeAfterCursor() {
    final s = _editable;
    if (s == null) return false;
    if (s.selection case SlotSelection(:final pos) when pos < s.strip.length && !s.strip.tokens[pos].isDigit) {
      _commit(s, s.strip.remove(pos), select: SlotSelection(pos));
      return true;
    }
    return removeSelected();
  }

  bool removeAt(int index) {
    final s = _editable;
    if (s == null || index < 0 || index >= s.strip.length || s.strip.tokens[index].isDigit) return false;
    _commit(s, s.strip.remove(index));
    return true;
  }

  void clearAll() {
    final s = _editable;
    if (s == null || s.strip.signCount == 0) return;
    _commit(s, Strip.start(s.number));
  }

  void undo() {
    final s = _editable;
    if (s == null || s.history.isEmpty) return;
    state = s.copyWith(
      strip: s.history.last,
      history: s.history.sublist(0, s.history.length - 1),
      clearSelection: true,
      wrongAttempt: false,
    );
  }

  void pause() {
    final s = _editable;
    if (s == null || s.pauseUsed || !s.canPause) return;
    state = s.copyWith(paused: true, pauseUsed: true, pauseLeft: Level.pauseSeconds);
  }

  void resume() {
    final s = state;
    if (s == null || !s.paused) return;
    state = s.copyWith(paused: false, clearPauseLeft: true);
  }

  CheckResult check({int streak = 0}) {
    final s = _editable;
    if (s == null || !s.strip.isComplete) return CheckResult.notReady;
    final v = s.verdict;
    if (!v.result.ok) return CheckResult.error;
    if (!v.isTrue) {
      state = s.copyWith(wrongAttempt: true);
      return CheckResult.wrong;
    }
    if (s.restriction != null && !s.restriction!.allows(s.board)) {
      state = s.copyWith(ruleBroken: true);
      return CheckResult.ruleBroken;
    }
    if (s.run != null) {
      state = s.copyWith(
        phase: GamePhase.solved,
        clearSelection: true,
        run: s.run!.solve(secondsLeft: s.secondsLeft),
      );
      return CheckResult.right;
    }
    final inTime = !s.timeUp;
    final points = s.alreadySolved || s.practice
        ? 0
        : s.level.pointsFor(
            secondsLeft: s.scoringSecondsLeft,
            inTime: inTime,
            hints: s.hintsUsed,
            blind: !s.sawLiveValues,
            streak: streak,
          );
    state = s.copyWith(
      phase: GamePhase.solved,
      clearSelection: true,
      solvedInTime: inTime,
      pointsEarned: points,
      streakUsed: streak,
      saveStatus: SaveStatus.saving,
    );
    return CheckResult.right;
  }

  void reveal(String solution) {
    final s = state;
    if (s == null || s.phase != GamePhase.playing) return;
    Strip strip;
    try {
      strip = Strip.fromBoard(SolutionCodec.decode(s.number, solution));
    } on FormatException {
      return;
    }
    state = s.copyWith(
      strip: strip,
      history: [...s.history, s.strip],
      phase: GamePhase.revealed,
      paused: false,
      clearSelection: true,
      wrongAttempt: false,
      solution: solution,
    );
  }

  void setSaveResult(SaveStatus status, {int? totalPoints, int? pointsEarned}) {
    final s = state;
    if (s == null) return;
    state = s.copyWith(saveStatus: status, totalPoints: totalPoints, pointsEarned: pointsEarned);
  }
}

final gameControllerProvider = NotifierProvider<GameController, GameState?>(GameController.new);
