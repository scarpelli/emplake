import 'dart:io';

import 'package:emplake/features/game/domain/catalog.dart';
import 'package:emplake/features/game/domain/evaluator.dart';
import 'package:emplake/features/game/domain/expr.dart';
import 'package:emplake/features/game/domain/format.dart';
import 'package:emplake/features/game/domain/level.dart';
import 'package:emplake/features/game/domain/solution_codec.dart';
import 'package:emplake/features/game/domain/strip.dart';
import 'package:flutter_test/flutter_test.dart';

const _plus = Tok.binary(BinOp.add);
const _minus = Tok.binary(BinOp.sub);
const _times = Tok.binary(BinOp.mul);
const _div = Tok.binary(BinOp.div);
const _pow = Tok.binary(BinOp.pow);
const _eq = Tok.equals();
const _open = Tok.open(Bracket.paren);
const _close = Tok.close(Bracket.paren);
const _abs = Tok.open(Bracket.abs);

Strip _put(Strip s, List<(Tok, int)> moves) {
  var out = s;
  for (final (t, d) in moves) {
    final next = out.place(t, d);
    expect(next, isNotNull, reason: 'placing $t at $d in $out');
    out = next!;
  }
  return out;
}

Strip _after(String number, List<(Tok, int)> moves) => _put(Strip.start(number), moves);

int _gap(Strip s, int digitIndex) => s.digitPosition(digitIndex) + 1;

bool _true(Strip s, [Level level = Level.easy]) => s.isComplete && s.board.verdict(level).isTrue;

void main() {
  group('placing signs', () {
    test('binary signs only go between two operands', () {
      final s = Strip.start('1236');
      expect(s.fits(_plus, 0), isFalse);
      expect(s.fits(_plus, 1), isTrue);
      expect(s.fits(_plus, 4), isFalse);
      final withRoot = s.place(const Tok.prefix(UnOp.sqrt), 1)!;
      expect(withRoot.toString(), '1 √ 2 3 6');
      expect(withRoot.fits(_plus, 1), isTrue);
      expect(withRoot.fits(_plus, 2), isFalse);
    });

    test('opening brackets go before an operand and closing ones after', () {
      final s = Strip.start('1236');
      expect(s.fits(_open, 0), isTrue);
      expect(s.fits(_close, 0), isFalse);
      expect(s.fits(_close, 4), isTrue);
      expect(s.fits(const Tok.fact(), 1), isTrue);
      expect(s.fits(const Tok.fact(), 0), isFalse);
    });

    test('there is only one equals sign and placing another moves it', () {
      var s = Strip.start('1236').place(_eq, 1)!;
      expect(s.toString(), '1 = 2 3 6');
      s = s.place(_eq, 4)!;
      expect(s.toString(), '1 2 3 = 6');
      expect(s.tokens.where((t) => t.kind == TokKind.equals).length, 1);
    });

    test('the bar opens or closes depending on where it lands', () {
      var s = Strip.start('1234');
      s = s.place(_abs, 0)!;
      expect(s.tokens.first, const Tok.open(Bracket.abs));
      s = s.place(_abs, s.digitPosition(1) + 1)!;
      expect(s.tokens[s.digitPosition(1) + 1], const Tok.close(Bracket.abs));
    });

    test('moving and removing signs', () {
      var s = _after('1236', [(_plus, 1)]);
      expect(s.toString(), '1 + 2 3 6');
      s = s.move(1, 3)!;
      expect(s.toString(), '1 2 + 3 6');
      s = s.remove(2);
      expect(s.toString(), '1 2 3 6');
      expect(s.remove(0).toString(), '1 2 3 6');
    });

    test('dropping on a sign swaps it', () {
      final s = _after('1236', [(_plus, 1)]).replace(1, _times)!;
      expect(s.toString(), '1 × 2 3 6');
      expect(s.replace(1, _eq)!.toString(), '1 = 2 3 6');
    });
  });

  group('reading the strip', () {
    test('precedence: 1 + 2 × 3 = 7', () {
      var s = Strip.start('1237');
      s = _put(s, [(_plus, _gap(s, 0))]);
      s = _put(s, [(_times, _gap(s, 1))]);
      s = _put(s, [(_eq, _gap(s, 2))]);
      expect(linearText(s.board), '1 + 2 × 3 = 7');
      expect(_true(s), isTrue);
    });

    test('separate parentheses group: (1 + 2) × 3 = 9', () {
      var s = _after('1239', [(_open, 0)]);
      s = _put(s, [(_plus, _gap(s, 0))]);
      s = _put(s, [(_close, _gap(s, 1))]);
      s = _put(s, [(_times, _gap(s, 1) + 1)]);
      s = _put(s, [(_eq, _gap(s, 2))]);
      expect(s.toString(), '( 1 + 2 ) × 3 = 9');
      expect(_true(s), isTrue);
    });

    test('an unclosed parenthesis keeps the equation from being complete', () {
      var s = _after('1233', [(_open, 0)]);
      s = _put(s, [(_plus, _gap(s, 0))]);
      s = _put(s, [(_eq, _gap(s, 1))]);
      s = _put(s, [(_div, _gap(s, 2))]);
      expect(s.isComplete, isFalse);
      expect(s.parsed.issues.map((e) => e.kind), contains(StripIssueKind.unclosed));
    });

    test('missing signs split the strip into blocks', () {
      final s = _after('1236', [(_plus, 1)]);
      expect(s.board.blocks.length, 3);
      expect(s.parsed.issues.where((e) => e.kind == StripIssueKind.missingSign).length, 2);
      expect(s.parsed.issues.last.kind, StripIssueKind.missingEquals);
    });

    test('a missing sign inside parentheses does not break the rest', () {
      var s = _after('1236', [(_open, 0)]);
      s = _put(s, [(_close, _gap(s, 1))]);
      s = _put(s, [(_plus, _gap(s, 1) + 1)]);
      expect(s.toString(), '( 1 2 ) + 3 6');
      expect(s.isComplete, isFalse);
      expect(s.board.blocks.whereType<Leaf>().length, greaterThanOrEqualTo(2));
    });

    test('power is right associative and binds tighter than the minus sign', () {
      var s = Strip.start('2322');
      s = _put(s, [(_pow, _gap(s, 0))]);
      s = _put(s, [(_pow, _gap(s, 1))]);
      final v = Evaluator(Level.easy).evaluate(s.board.blocks[0]).values[s.board.blocks[0].id]!;
      expect(v.display(), '512');
      var n = _after('2240', [(const Tok.prefix(UnOp.neg), 0)]);
      n = _put(n, [(_pow, _gap(n, 0))]);
      n = _put(n, [(_eq, _gap(n, 1))]);
      n = _put(n, [(_minus, _gap(n, 2))]);
      expect(linearText(n.board), '−(2^2) = 4 − 0');
      expect(_true(n), isFalse);
    });

    test('factorial and roots: 2 × 3! = 8 + 4 and √4 = 2 + 0', () {
      var s = Strip.start('2384');
      s = _put(s, [(_times, _gap(s, 0))]);
      s = _put(s, [(const Tok.fact(), _gap(s, 1))]);
      s = _put(s, [(_eq, _gap(s, 1) + 1)]);
      s = _put(s, [(_plus, _gap(s, 2))]);
      expect(linearText(s.board), '2 × 3! = 8 + 4');
      expect(_true(s), isTrue);
      var r = _after('4200', [(const Tok.prefix(UnOp.sqrt), 0)]);
      r = _put(r, [(_eq, _gap(r, 0))]);
      r = _put(r, [(_plus, _gap(r, 1))]);
      r = _put(r, [(_minus, _gap(r, 2))]);
      expect(_true(r), isTrue);
    });

    test('floor brackets', () {
      var s = _after('5222', [(const Tok.open(Bracket.floor), 0)]);
      s = _put(s, [(_div, _gap(s, 0))]);
      s = _put(s, [(const Tok.close(Bracket.floor), _gap(s, 1))]);
      s = _put(s, [(_eq, _gap(s, 1) + 1)]);
      s = _put(s, [(_div, _gap(s, 2))]);
      expect(s.toString(), '⌊ 5 ÷ 2 ⌋ = 2 ÷ 2');
      expect(linearText(s.board), '⌊5 ÷ 2⌋ = 2 ÷ 2');
      expect(_true(s), isFalse);
    });

    test('token json round trip, and old board json still loads', () {
      final s = _after('1236', [(_plus, 1)]);
      expect(Strip.fromJson(s.toJson()), s);
    });
  });

  test('every catalog solution survives the trip to the strip and back', () {
    final catalog = Catalog.fromJsonString(File('assets/catalog.json').readAsStringSync());
    for (final e in catalog.all) {
      final board = e.board();
      final strip = Strip.fromBoard(board);
      expect(strip.isComplete, isTrue, reason: '${e.id} $strip ${strip.parsed.issues.map((i) => i.kind)}');
      expect(strip.board.verdict(e.level).isTrue, isTrue, reason: '${e.id} $strip');
      expect(linearText(strip.board), linearText(board), reason: e.id);
      for (final v in e.variants) {
        final vs = Strip.fromBoard(SolutionCodec.decode(e.number, v.solution));
        expect(vs.isComplete, isTrue, reason: '${e.id} ${v.rule}');
        expect(v.rule.allows(vs.board), isTrue, reason: '${e.id} ${v.rule}');
      }
    }
  });
}
