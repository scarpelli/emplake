import 'dart:io';

import 'package:emplake/features/game/domain/catalog.dart';
import 'package:emplake/features/game/domain/compiler_check.dart';
import 'package:emplake/features/game/domain/evaluator.dart';
import 'package:emplake/features/game/domain/expression_compiler.dart';
import 'package:emplake/features/game/domain/level.dart';
import 'package:emplake/features/game/domain/solution_codec.dart';
import 'package:emplake/features/game/domain/strip.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final catalog = Catalog.fromJsonString(File('assets/catalog.json').readAsStringSync());

  test('the compiler reads the expressions the app writes for it', () {
    expect(isExprTrue('(2 * (3!)) = (8 + 4)'), isTrue);
    expect(isExprTrue('(sqrt2 4) = (2 + 0)'), isTrue);
    expect(isExprTrue('(-(2 ** 2)) = (4 - 0)'), isFalse);
  });

  test('wherever the compiler can judge, it agrees with the app', () {
    var judged = 0;
    for (final e in catalog.all) {
      final board = Strip.fromBoard(e.board()).board;
      final v = board.verdict(e.level);
      expect(v.sidesMatch, isTrue, reason: e.id);
      if (v.compiler != null) {
        judged++;
        expect(v.compiler, isTrue, reason: '${e.id} ${CompilerCheck.expression(board.blocks[0])}');
      }
      for (final variant in e.variants) {
        final vb = SolutionCodec.decode(e.number, variant.solution);
        final vv = vb.verdict(e.level);
        if (vv.compiler != null) expect(vv.compiler, vv.sidesMatch, reason: '${e.id} ${variant.rule}');
      }
    }
    expect(judged, greaterThan(catalog.length ~/ 3));
    // ignore: avoid_print
    print('isExprTrue judged $judged of ${catalog.length} catalog solutions');
  });

  test('a wrong equation is wrong for both', () {
    final b = SolutionCodec.decode('1234', '=(+(1,2),+(3,4))');
    final v = b.verdict(Level.hard);
    expect(v.compiler, isFalse);
    expect(v.sidesMatch, isFalse);
  });
}
