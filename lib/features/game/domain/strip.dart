import 'board.dart';
import 'expr.dart';
import 'format.dart';

enum Bracket {
  paren('(', ')', null),
  abs('|', '|', UnOp.abs),
  floor('⌊', '⌋', UnOp.floor),
  ceil('⌈', '⌉', UnOp.ceil);

  const Bracket(this.open, this.close, this.unary);

  final String open;
  final String close;
  final UnOp? unary;

  static Bracket? of(UnOp op) => switch (op) {
    UnOp.abs => Bracket.abs,
    UnOp.floor => Bracket.floor,
    UnOp.ceil => Bracket.ceil,
    _ => null,
  };
}

enum TokKind { digit, binary, equals, prefix, postfix, open, close }

class Tok {
  const Tok._(this.kind, {this.index, this.bin, this.un, this.bracket});

  const Tok.digit(int index) : this._(TokKind.digit, index: index);
  const Tok.binary(BinOp op) : this._(TokKind.binary, bin: op);
  const Tok.equals() : this._(TokKind.equals);
  const Tok.prefix(UnOp op) : this._(TokKind.prefix, un: op);
  const Tok.fact() : this._(TokKind.postfix, un: UnOp.fact);
  const Tok.open(Bracket b) : this._(TokKind.open, bracket: b);
  const Tok.close(Bracket b) : this._(TokKind.close, bracket: b);

  factory Tok.unary(UnOp op) {
    if (op == UnOp.fact) return const Tok.fact();
    final b = Bracket.of(op);
    return b != null ? Tok.open(b) : Tok.prefix(op);
  }

  final TokKind kind;
  final int? index;
  final BinOp? bin;
  final UnOp? un;
  final Bracket? bracket;

  bool get isDigit => kind == TokKind.digit;
  bool get isSign => kind == TokKind.binary || kind == TokKind.equals;
  bool get isBracket => kind == TokKind.open || kind == TokKind.close;

  bool get endsOperand => kind == TokKind.digit || kind == TokKind.close || kind == TokKind.postfix;
  bool get startsOperand => kind == TokKind.digit || kind == TokKind.open || kind == TokKind.prefix;

  Enum? get op => bin ?? un ?? bracket?.unary;

  String symbol([List<int>? digits]) => switch (kind) {
    TokKind.digit => digits == null ? '#' : '${digits[index!]}',
    TokKind.binary => bin!.symbol,
    TokKind.equals => '=',
    TokKind.prefix => un!.symbol,
    TokKind.postfix => '!',
    TokKind.open => bracket!.open,
    TokKind.close => bracket!.close,
  };

  String encode() => switch (kind) {
    TokKind.digit => 'd$index',
    TokKind.binary => 'b${bin!.name}',
    TokKind.equals => '=',
    TokKind.prefix => 'p${un!.name}',
    TokKind.postfix => '!',
    TokKind.open => 'o${bracket!.name}',
    TokKind.close => 'c${bracket!.name}',
  };

  static Tok decode(String s) {
    final body = s.substring(1);
    return switch (s[0]) {
      'd' => Tok.digit(int.parse(body)),
      'b' => Tok.binary(BinOp.values.byName(body)),
      '=' => const Tok.equals(),
      'p' => Tok.prefix(UnOp.values.byName(body)),
      '!' => const Tok.fact(),
      'o' => Tok.open(Bracket.values.byName(body)),
      'c' => Tok.close(Bracket.values.byName(body)),
      _ => throw FormatException('bad token', s),
    };
  }

  @override
  bool operator ==(Object other) =>
      other is Tok &&
      other.kind == kind &&
      other.index == index &&
      other.bin == bin &&
      other.un == un &&
      other.bracket == bracket;

  @override
  int get hashCode => Object.hash(kind, index, bin, un, bracket);

  @override
  String toString() => encode();
}

enum StripIssueKind { missingSign, unclosed, strayClose, missingEquals }

class StripIssue {
  const StripIssue(this.kind, this.at);

  final StripIssueKind kind;

  final int at;
}

class Strip {
  Strip._(this.digits, List<Tok> tokens) : tokens = List.unmodifiable(tokens);

  factory Strip.start(String number) {
    final digits = number.split('').map(int.parse).toList(growable: false);
    return Strip._(digits, [for (var i = 0; i < digits.length; i++) Tok.digit(i)]);
  }

  factory Strip.of(List<int> digits, List<Tok> tokens) => Strip._(List.unmodifiable(digits), tokens);

  factory Strip.fromBoard(Board board) {
    final out = <Tok>[];
    for (var i = 0; i < board.blocks.length; i++) {
      if (i > 0 && i - 1 == board.eqGap) out.add(const Tok.equals());
      out.addAll(tokensOfNode(board.blocks[i]));
    }
    return Strip._(board.digits, out);
  }

  static List<Tok> tokensOfNode(Node node) {
    final out = <Tok>[];
    final seen = <int>{};
    var digit = 0;
    for (final t in linearNodeTokens(node)) {
      final raw = t.text;
      final s = raw.trim();
      if (s.isEmpty) continue;
      final d = int.tryParse(s);
      if (d != null) {
        final n = t.nodeId == null ? null : node.find(t.nodeId!);
        out.add(Tok.digit(n is Leaf ? n.index : digit));
        digit++;
        continue;
      }
      switch (s) {
        case '+':
          out.add(const Tok.binary(BinOp.add));
        case '−' when raw.length > 1:
          out.add(const Tok.binary(BinOp.sub));
        case '−':
          out.add(const Tok.prefix(UnOp.neg));
        case '×':
          out.add(const Tok.binary(BinOp.mul));
        case '÷':
          out.add(const Tok.binary(BinOp.div));
        case '^':
          out.add(const Tok.binary(BinOp.pow));
        case '√':
          out.add(const Tok.prefix(UnOp.sqrt));
        case '∛':
          out.add(const Tok.prefix(UnOp.cbrt));
        case '!':
          out.add(const Tok.fact());
        case '(':
          out.add(const Tok.open(Bracket.paren));
        case ')':
          out.add(const Tok.close(Bracket.paren));
        case '|':
          out.add(seen.add(t.nodeId ?? -1) ? const Tok.open(Bracket.abs) : const Tok.close(Bracket.abs));
        case '⌊':
          out.add(const Tok.open(Bracket.floor));
        case '⌋':
          out.add(const Tok.close(Bracket.floor));
        case '⌈':
          out.add(const Tok.open(Bracket.ceil));
        case '⌉':
          out.add(const Tok.close(Bracket.ceil));
        default:
          throw FormatException('unknown formula token', s);
      }
    }
    return out;
  }

  final List<int> digits;
  final List<Tok> tokens;

  String get number => digits.join();

  int get length => tokens.length;

  int get signCount => tokens.where((t) => !t.isDigit).length;

  int? get equalsAt {
    final i = tokens.indexWhere((t) => t.kind == TokKind.equals);
    return i < 0 ? null : i;
  }

  Tok? _at(int i) => i >= 0 && i < tokens.length ? tokens[i] : null;

  int digitPosition(int digitIndex) => tokens.indexWhere((t) => t.isDigit && t.index == digitIndex);

  int? gapOf(int pos) {
    var digitsBefore = 0;
    for (var i = 0; i < pos && i < tokens.length; i++) {
      if (tokens[i].isDigit) digitsBefore++;
    }
    final g = digitsBefore - 1;
    return g >= 0 && g < digits.length - 1 ? g : null;
  }

  Tok resolve(Tok t, int pos) {
    if (t.bracket != Bracket.abs) return t;
    final left = _at(pos - 1), right = _at(pos);
    var depth = 0;
    for (var i = 0; i < pos; i++) {
      final x = tokens[i];
      if (x.bracket == Bracket.abs) depth += x.kind == TokKind.open ? 1 : -1;
    }
    final canClose = left?.endsOperand ?? false;
    final canOpen = right?.startsOperand ?? false;
    if (canClose && (depth > 0 || !canOpen)) return const Tok.close(Bracket.abs);
    return const Tok.open(Bracket.abs);
  }

  bool fits(Tok t, int pos) {
    if (pos < 0 || pos > tokens.length || t.isDigit) return false;
    final left = _at(pos - 1), right = _at(pos);
    switch (t.kind) {
      case TokKind.binary:
        return (left?.endsOperand ?? false) && (right?.startsOperand ?? false);
      case TokKind.equals:
        return (left?.endsOperand ?? false) && (right?.startsOperand ?? false) && equalsAt == null;
      case TokKind.prefix || TokKind.open:
        return right?.startsOperand ?? false;
      case TokKind.postfix || TokKind.close:
        return left?.endsOperand ?? false;
      case TokKind.digit:
        return false;
    }
  }

  Strip? place(Tok t, int pos) {
    var base = this;
    var at = pos;
    if (t.kind == TokKind.equals && equalsAt != null) {
      final e = equalsAt!;
      if (pos == e || pos == e + 1) return null;
      base = remove(e);
      if (pos > e) at = pos - 1;
    }
    final r = base.resolve(t, at);
    if (!base.fits(r, at)) return null;
    return Strip._(digits, [...base.tokens]..insert(at, r));
  }

  List<int> placesFor(Tok t) => [
    for (var p = 0; p <= tokens.length; p++)
      if (place(t, p) != null) p,
  ];

  Strip remove(int i) {
    if (i < 0 || i >= tokens.length || tokens[i].isDigit) return this;
    return Strip._(digits, [...tokens]..removeAt(i));
  }

  Strip? move(int from, int pos) {
    if (from < 0 || from >= tokens.length || tokens[from].isDigit) return null;
    if (pos == from || pos == from + 1) return null;
    final t = tokens[from];
    final base = remove(from);
    final at = pos > from ? pos - 1 : pos;
    final generic = t.bracket == Bracket.abs ? const Tok.open(Bracket.abs) : t;
    return base.place(generic, at);
  }

  Strip? replace(int i, Tok t) {
    if (i < 0 || i >= tokens.length || tokens[i].isDigit) return null;
    final old = tokens[i];
    if (old == t) return null;
    final base = remove(i);
    return base.place(t, i);
  }

  List<int> movesFor(int from) => [
    for (var p = 0; p <= tokens.length; p++)
      if (move(from, p) != null) p,
  ];

  late final StripParse parsed = _Parser(this).run();

  Board get board => parsed.board;

  bool get isComplete => parsed.isComplete;

  Map<String, dynamic> toJson() => {
    'digits': digits,
    'tokens': [for (final t in tokens) t.encode()],
  };

  factory Strip.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('blocks')) return Strip.fromBoard(Board.fromJson(json));
    return Strip._(List.unmodifiable((json['digits'] as List).cast<int>()), [
      for (final t in json['tokens'] as List) Tok.decode(t as String),
    ]);
  }

  @override
  bool operator ==(Object other) =>
      other is Strip && other.number == number && other.tokens.length == tokens.length && _sameTokens(other);

  bool _sameTokens(Strip other) {
    for (var i = 0; i < tokens.length; i++) {
      if (tokens[i] != other.tokens[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(number, Object.hashAll(tokens));

  @override
  String toString() => tokens.map((t) => t.symbol(digits)).join(' ');
}

class StripParse {
  const StripParse({required this.board, required this.issues, required this.nodeTokens});

  final Board board;

  final List<StripIssue> issues;

  final Map<int, List<int>> nodeTokens;

  bool get isComplete => issues.isEmpty && board.isComplete;

  int? tokenNode(int tokenIndex) {
    for (final e in nodeTokens.entries) {
      if (e.value.contains(tokenIndex)) return e.key;
    }
    return null;
  }
}

int nodeIdOfToken(int tokenIndex) => 100 + tokenIndex;

class _Broken implements Exception {
  const _Broken(this.at);
  final int at;
}

class _Parser {
  _Parser(this.strip) : toks = strip.tokens;

  final Strip strip;
  final List<Tok> toks;
  final issues = <StripIssue>[];
  final nodeTokens = <int, List<int>>{};
  late final Set<int> ignored;
  late final Map<int, int> match;
  int i = 0;

  StripParse run() {
    _matchBrackets();
    final blocks = <Node>[];
    int? eqGap;
    var sawEquals = false;
    while (_skipIgnored() < toks.length) {
      final t = toks[i];
      if (t.kind == TokKind.equals) {
        sawEquals = true;
        if (blocks.isNotEmpty && eqGap == null) eqGap = blocks.length - 1;
        i++;
        continue;
      }
      if (!t.startsOperand) {
        i++;
        continue;
      }
      final start = i;
      final known = {...nodeTokens.keys};
      try {
        blocks.add(_expr());
      } on _Broken catch (b) {
        nodeTokens.removeWhere((k, _) => !known.contains(k));
        issues.add(StripIssue(StripIssueKind.missingSign, b.at));
        final end = _groupEnd(start, b.at);
        for (var k = start; k <= end && k < toks.length; k++) {
          final x = toks[k];
          if (x.isDigit) blocks.add(_leaf(k));
        }
        i = end + 1;
        continue;
      }
      if (_skipIgnored() < toks.length && toks[i].startsOperand) {
        issues.add(StripIssue(StripIssueKind.missingSign, i));
      }
    }
    if (!sawEquals) issues.add(StripIssue(StripIssueKind.missingEquals, toks.length));
    issues.sort((a, b) => a.at.compareTo(b.at));
    return StripParse(
      board: Board.parsed(strip.digits, blocks, eqGap),
      issues: List.unmodifiable(issues),
      nodeTokens: nodeTokens,
    );
  }

  void _matchBrackets() {
    final stack = <int>[];
    final m = <int, int>{};
    final stray = <int>{};
    for (var k = 0; k < toks.length; k++) {
      final t = toks[k];
      if (t.kind == TokKind.open) {
        stack.add(k);
      } else if (t.kind == TokKind.close) {
        if (stack.isNotEmpty && toks[stack.last].bracket == t.bracket) {
          final o = stack.removeLast();
          m[o] = k;
          m[k] = o;
        } else {
          stray.add(k);
          issues.add(StripIssue(StripIssueKind.strayClose, k));
        }
      }
    }
    for (final o in stack) {
      issues.add(StripIssue(StripIssueKind.unclosed, o));
    }
    ignored = {...stray, ...stack};
    match = m;
  }

  int _groupEnd(int start, int at) {
    var end = at;
    for (var k = start; k <= at && k < toks.length; k++) {
      final m = match[k];
      if (toks[k].kind == TokKind.open && m != null && m > end) end = m;
    }
    var k = end + 1;
    while (k < toks.length &&
        (ignored.contains(k) || toks[k].kind == TokKind.postfix || toks[k].kind == TokKind.close)) {
      k++;
    }
    return k - 1;
  }

  int _skipIgnored() {
    while (i < toks.length && ignored.contains(i)) {
      i++;
    }
    return i;
  }

  Tok? get _peek => _skipIgnored() < toks.length ? toks[i] : null;

  Leaf _leaf(int k) {
    final idx = toks[k].index!;
    nodeTokens[idx] = [k];
    return Leaf(idx, strip.digits[idx], idx);
  }

  static int _prec(BinOp op) => switch (op) {
    BinOp.add || BinOp.sub => 1,
    BinOp.mul || BinOp.div => 2,
    BinOp.pow => 3,
  };

  Node _expr([int minPrec = 1]) {
    var lhs = _neg();
    while (true) {
      final t = _peek;
      if (t == null || t.kind != TokKind.binary) break;
      final p = _prec(t.bin!);
      if (p < minPrec) break;
      final at = i++;
      final rhs = t.bin == BinOp.pow ? _expr(p) : _expr(p + 1);
      lhs = Binary(nodeIdOfToken(at), t.bin!, lhs, rhs);
      nodeTokens[nodeIdOfToken(at)] = [at];
    }
    return lhs;
  }

  Node _neg() {
    final t = _peek;
    if (t != null && t.kind == TokKind.prefix && t.un == UnOp.neg) {
      final at = i++;
      final child = _neg();
      nodeTokens[nodeIdOfToken(at)] = [at];
      return Unary(nodeIdOfToken(at), UnOp.neg, child);
    }
    final base = _root();
    final next = _peek;
    if (next != null && next.kind == TokKind.binary && next.bin == BinOp.pow) {
      final at = i++;
      final exp = _neg();
      nodeTokens[nodeIdOfToken(at)] = [at];
      return Binary(nodeIdOfToken(at), BinOp.pow, base, exp);
    }
    return base;
  }

  Node _root() {
    final t = _peek;
    if (t != null && t.kind == TokKind.prefix && t.un != UnOp.neg) {
      final at = i++;
      final child = _root();
      nodeTokens[nodeIdOfToken(at)] = [at];
      return Unary(nodeIdOfToken(at), t.un!, child);
    }
    return _postfix();
  }

  Node _postfix() {
    var n = _primary();
    while (true) {
      final t = _peek;
      if (t == null || t.kind != TokKind.postfix) break;
      final at = i++;
      nodeTokens[nodeIdOfToken(at)] = [at];
      n = Unary(nodeIdOfToken(at), UnOp.fact, n);
    }
    return n;
  }

  Node _primary() {
    final t = _peek;
    if (t == null) throw _Broken(i);
    if (t.isDigit) {
      final k = i++;
      return _leaf(k);
    }
    if (t.kind == TokKind.open) {
      final open = i++;
      final close = match[open]!;
      final inner = _expr();
      if (_skipIgnored() != close) throw _Broken(i);
      i++;
      final b = t.bracket!;
      if (b == Bracket.paren) {
        final prior = inner.parens;
        final grouped = prior ? inner : inner.withParens(true);
        return grouped;
      }
      nodeTokens[nodeIdOfToken(open)] = [open, close];
      return Unary(nodeIdOfToken(open), b.unary!, inner);
    }
    if (t.kind == TokKind.prefix) return _neg();
    throw _Broken(i);
  }
}
