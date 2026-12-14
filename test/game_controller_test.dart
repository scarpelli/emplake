import 'package:emplake/core/prefs.dart';
import 'package:emplake/features/game/application/game_controller.dart';
import 'package:emplake/features/game/domain/expr.dart';
import 'package:emplake/features/game/domain/format.dart';
import 'package:emplake/features/game/domain/level.dart';
import 'package:emplake/features/game/domain/strip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/strip_input.dart';

Future<ProviderContainer> makeContainer() async {
  final prefs = await SharedPreferences.getInstance();
  return ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)]);
}

void play9227(ProviderContainer container) => typeStrip(container, '9 − √ ( 2 + 2 ) = 7');

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('a full game typed into the strip, then checked', () async {
    final container = await makeContainer();
    addTearDown(container.dispose);
    final c = container.read(gameControllerProvider.notifier);
    c.start(mode: GameMode.random, level: Level.intermediate, number: '9227');
    play9227(container);

    final s = container.read(gameControllerProvider)!;
    expect(linearText(s.board), '9 − √(2 + 2) = 7');
    expect(s.board.isComplete, isTrue);

    expect(c.check(), CheckResult.right);
    final done = container.read(gameControllerProvider)!;
    expect(done.phase, GamePhase.solved);
    expect(done.solvedInTime, isTrue);
    expect(done.pointsEarned, Level.intermediate.pointsFor(secondsLeft: Level.intermediate.seconds, inTime: true));
  });

  test('changing an operator, undo and a false equation', () async {
    final container = await makeContainer();
    addTearDown(container.dispose);
    final c = container.read(gameControllerProvider.notifier);
    c.start(mode: GameMode.random, level: Level.hard, number: '8796');
    typeStrip(container, '8 + 7');
    c.tapSign(1);
    c.pick(const Tok.binary(BinOp.mul));
    expect(linearText(container.read(gameControllerProvider)!.board), '8 × 7   9   6');
    c.undo();
    expect(linearText(container.read(gameControllerProvider)!.board), '8 + 7   9   6');
    c.clearSelection();
    typeStrip(container, '8 7 = 9 − 6');
    expect(c.check(), CheckResult.wrong);
    expect(container.read(gameControllerProvider)!.wrongAttempt, isTrue);
    c.undo();
    expect(container.read(gameControllerProvider)!.wrongAttempt, isFalse);
  });

  test('a hint after a false equation replaces its banner', () async {
    final container = await makeContainer();
    addTearDown(container.dispose);
    final c = container.read(gameControllerProvider.notifier);
    c.start(mode: GameMode.random, level: Level.hard, number: '8796');
    typeStrip(container, '8 + 7 = 9 − 6');
    expect(c.check(), CheckResult.wrong);
    c.useHint('=(+(8,7),*(9,6))');
    final s = container.read(gameControllerProvider)!;
    expect(s.hintsUsed, 1);
    expect(s.wrongAttempt, isFalse);
  });

  test('only one pause per number', () async {
    final container = await makeContainer();
    addTearDown(container.dispose);
    final c = container.read(gameControllerProvider.notifier);
    c.start(mode: GameMode.random, level: Level.easy, number: '1234');
    c.pause();
    expect(container.read(gameControllerProvider)!.paused, isTrue);
    c.resume();
    c.pause();
    expect(container.read(gameControllerProvider)!.paused, isFalse);
    expect(container.read(gameControllerProvider)!.pauseUsed, isTrue);
  });

  test('a game in progress is restored paused after reopening', () async {
    final first = await makeContainer();
    final c = first.read(gameControllerProvider.notifier);
    c.start(mode: GameMode.specific, level: Level.intermediate, number: '9227');
    typeStrip(first, '9 2 + 2');
    first.dispose();

    final second = await makeContainer();
    addTearDown(second.dispose);
    final restored = second.read(gameControllerProvider)!;
    expect(restored.mode, GameMode.specific);
    expect(restored.number, '9227');
    expect(linearText(restored.board), '9   2 + 2   7');
    expect(restored.paused, isTrue);
    expect(restored.pauseUsed, isFalse, reason: 'restoring must not spend the player\'s pause');
    expect(restored.history, isNotEmpty);
  });

  test('clearing the game forgets it', () async {
    final first = await makeContainer();
    first.read(gameControllerProvider.notifier)
      ..start(mode: GameMode.random, level: Level.easy, number: '1234')
      ..clear();
    first.dispose();
    final second = await makeContainer();
    addTearDown(second.dispose);
    expect(second.read(gameControllerProvider), isNull);
  });
}
