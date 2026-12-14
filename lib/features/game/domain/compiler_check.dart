import 'board.dart';
import 'evaluator.dart';
import 'expr.dart';
import 'expression_compiler.dart' as compiler;
import 'number_value.dart';

abstract final class CompilerCheck {
  static const _limit = compiler.maximumPossibleValue;
  static const _maxExp = compiler.maxNumberExp;
  static const _maxFact = 9;

  static String expression(Node n) => switch (n) {
    Leaf(:final digit) => '$digit',
    Binary(:final op, :final left, :final right) => '(${expression(left)} ${_binary(op)} ${expression(right)})',
    Unary(:final op, :final child) => switch (op) {
      UnOp.neg => '(-${_group(child)})',
      UnOp.sqrt => '(sqrt2 ${_group(child)})',
      UnOp.cbrt => '(sqrt3 ${_group(child)})',
      UnOp.fact => '(${_group(child)}!)',
      UnOp.abs || UnOp.floor || UnOp.ceil => throw UnsupportedError('${op.name} is not in the compiler'),
    },
  };

  static String _group(Node n) => n is Leaf ? expression(n) : '(${expression(n)})';

  static String _binary(BinOp op) => switch (op) {
    BinOp.add => '+',
    BinOp.sub => '-',
    BinOp.mul => '*',
    BinOp.div => '/',
    BinOp.pow => '**',
  };

  static int? _int(NumValue? v) {
    final e = v?.exact;
    if (e == null || !e.isInteger) return null;
    final n = e.num;
    if (n.abs() > BigInt.from(_limit)) return null;
    return n.toInt();
  }

  static bool supports(Node n, Map<int, NumValue> values) {
    for (final x in n.descendants) {
      final v = _int(values[x.id]);
      if (v == null) return false;
      switch (x) {
        case Leaf():
          break;
        case Binary(:final op, :final left, :final right):
          if (op == BinOp.pow) {
            final a = _int(values[left.id]), b = _int(values[right.id]);
            if (a == null || b == null || a.abs() > _maxExp || b.abs() > _maxExp || b < 0) return false;
          }
        case Unary(:final op, :final child):
          final c = _int(values[child.id]);
          if (c == null) return false;
          switch (op) {
            case UnOp.abs || UnOp.floor || UnOp.ceil:
              return false;
            case UnOp.fact when c > _maxFact:
              return false;
            case UnOp.cbrt when c < 0:
              return false;
            default:
              break;
          }
      }
    }
    return true;
  }

  static bool? judge(Board board, EvalResult result) {
    if (!board.isComplete || !result.ok) return null;
    final left = board.blocks[0], right = board.blocks[1];
    if (!supports(left, result.values) || !supports(right, result.values)) return null;
    return compiler.isExprTrue('${expression(left)} = ${expression(right)}');
  }
}
