import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../../../core/l10n_helpers.dart';
import '../../../core/theme/blueprint.dart';
import '../application/game_controller.dart';
import '../domain/strip.dart';

class StripGeometry {
  final _tokens = <int, GlobalKey>{};

  GlobalKey _of(int i) => _tokens.putIfAbsent(i, GlobalKey.new);

  Offset? globalCenter(int tokenIndex) {
    final box = _tokens[tokenIndex]?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(box.size.center(Offset.zero));
  }
}

class StripView extends StatefulWidget {
  const StripView({
    super.key,
    required this.strip,
    this.selection,
    this.slotsFor,
    this.canReplace,
    this.onDrop,
    this.onReplace,
    this.onDropOutside,
    this.onMiss,
    this.onTapSlot,
    this.onTapSign,
    this.onRemoveSign,
    this.errorTokens = const {},
    this.hintGaps = const {},
    this.geometry,
    this.compact = false,
    this.enabled = true,
    this.slotGlobalCenter,
  });

  final Strip strip;
  final Selection? selection;
  final List<int> Function(SignDrag drag)? slotsFor;
  final bool Function(SignDrag drag, int index)? canReplace;
  final void Function(SignDrag drag, int pos)? onDrop;
  final void Function(SignDrag drag, int index)? onReplace;
  final ValueChanged<SignDrag>? onDropOutside;
  final ValueChanged<SignDrag>? onMiss;
  final ValueChanged<int>? onTapSlot;
  final ValueChanged<int>? onTapSign;
  final ValueChanged<int>? onRemoveSign;
  final Set<int> errorTokens;
  final Set<int> hintGaps;
  final StripGeometry? geometry;
  final bool compact;
  final bool enabled;
  final SlotLocator? slotGlobalCenter;

  bool get interactive => onDrop != null && enabled;

  @override
  State<StripView> createState() => _StripViewState();
}

class SlotLocator {
  _StripViewState? _view;

  Offset? globalCenter(int pos) => _view?._slotCenter(pos);
}

class _StripViewState extends State<StripView> {
  final _slotKeys = <int, GlobalKey>{};
  final _signKeys = <int, GlobalKey>{};
  final _areaKey = GlobalKey();
  late final _fallbackGeometry = StripGeometry();
  int? _hoverSlot;
  int? _hoverSign;
  bool _dragInside = false;

  StripGeometry get _geometry => widget.geometry ?? _fallbackGeometry;

  GlobalKey _slotKey(int pos) => _slotKeys.putIfAbsent(pos, GlobalKey.new);

  @override
  void initState() {
    super.initState();
    widget.slotGlobalCenter?._view = this;
    SignDraggable.active.addListener(_onDrag);
  }

  @override
  void didUpdateWidget(StripView old) {
    super.didUpdateWidget(old);
    if (old.slotGlobalCenter != widget.slotGlobalCenter) {
      old.slotGlobalCenter?._view = null;
      widget.slotGlobalCenter?._view = this;
    }
  }

  @override
  void dispose() {
    SignDraggable.active.removeListener(_onDrag);
    if (widget.slotGlobalCenter?._view == this) widget.slotGlobalCenter?._view = null;
    super.dispose();
  }

  void _onDrag() {
    if (!mounted) return;
    setState(() {
      if (SignDraggable.active.value == null) {
        _hoverSlot = null;
        _hoverSign = null;
        _dragInside = false;
      }
    });
  }

  Offset? _slotCenter(int pos) {
    final box = _slotKeys[pos]?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(box.size.center(Offset.zero));
  }

  Rect? _rectOf(GlobalKey? key) {
    final box = key?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  SignDrag? get _inHand {
    final dragging = SignDraggable.active.value;
    if (dragging != null) return dragging;
    return switch (widget.selection) {
      CarrySelection(:final tok) => PaletteDrag(tok),
      SignSelection(:final index) => PlacedDrag(index),
      _ => null,
    };
  }

  Set<int> _openSlots() {
    if (!widget.interactive) return const {};
    final hand = _inHand;
    if (hand == null || widget.slotsFor == null) return const {};
    return widget.slotsFor!(hand).toSet();
  }

  void _track(SignDrag drag, Offset pointer) {
    int? sign;
    if (drag is PaletteDrag && widget.canReplace != null) {
      final s = widget.strip;
      for (final e in _signKeys.entries) {
        if (e.key >= s.length || s.tokens[e.key].isDigit) continue;
        final r = _rectOf(e.value);
        if (r != null && r.inflate(2).contains(pointer) && widget.canReplace!(drag, e.key)) {
          sign = e.key;
          break;
        }
      }
    }
    int? best;
    if (sign == null) {
      var bestD = double.infinity;
      for (final p in widget.slotsFor?.call(drag) ?? const <int>[]) {
        final c = _slotCenter(p);
        if (c == null) continue;
        final d = (c.dx - pointer.dx).abs() + 2.5 * (c.dy - pointer.dy).abs();
        if (d < bestD) {
          bestD = d;
          best = p;
        }
      }
    }
    if (sign != _hoverSign || best != _hoverSlot || !_dragInside) {
      setState(() {
        _hoverSign = sign;
        _hoverSlot = best;
        _dragInside = true;
      });
    }
  }

  void _accept(SignDrag drag) {
    final sign = _hoverSign, slot = _hoverSlot;
    setState(() {
      _hoverSign = null;
      _hoverSlot = null;
      _dragInside = false;
    });
    if (sign != null) {
      widget.onReplace?.call(drag, sign);
    } else if (slot != null) {
      widget.onDrop?.call(drag, slot);
    } else if (drag is PaletteDrag) {
      widget.onMiss?.call(drag);
    }
  }

  String _slotLabel(BuildContext context, int pos) {
    final l = context.l10n;
    final s = widget.strip;
    final gap = s.gapOf(pos);
    if (gap != null) return l.slotBetween(s.digits[gap], s.digits[gap + 1]);
    final before = s.tokens.take(pos).any((t) => t.isDigit);
    return before ? l.slotEnd(s.digits.last) : l.slotStart(s.digits.first);
  }

  Set<int> _missingSlots() => {
    for (final i in widget.strip.parsed.issues)
      if (i.kind == StripIssueKind.missingSign) i.at,
  };

  Set<int> _hintSlots() {
    if (widget.hintGaps.isEmpty) return const {};
    final s = widget.strip;
    final out = <int>{};
    for (var p = 0; p <= s.length; p++) {
      final g = s.gapOf(p);
      if (g != null && widget.hintGaps.contains(g)) out.add(p);
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strip;
    final open = _openSlots();
    final missing = _missingSlots();
    final hinted = _hintSlots();
    final cursor = switch (widget.selection) {
      SlotSelection(:final pos) => pos,
      _ => null,
    };
    final selectedSign = switch (widget.selection) {
      SignSelection(:final index) => index,
      _ => null,
    };
    final dragging = SignDraggable.active.value;
    final movingIndex = dragging is PlacedDrag ? dragging.index : null;

    Widget slot(int pos) => _Slot(
      key: _slotKey(pos),
      compact: widget.compact,
      open: open.contains(pos),
      hover: _hoverSlot == pos,
      cursor: cursor == pos,
      missing: missing.contains(pos) && widget.interactive,
      hint: hinted.contains(pos),
      label: _slotLabel(context, pos),
      onTap: widget.interactive && widget.onTapSlot != null ? () => widget.onTapSlot!(pos) : null,
    );

    Widget token(int i) {
      final t = s.tokens[i];
      final tile = _TokenTile(
        key: _geometry._of(i),
        tok: t,
        digits: s.digits,
        compact: widget.compact,
        selected: selectedSign == i,
        error: widget.errorTokens.contains(i),
        replaceHover: _hoverSign == i,
        ghost: movingIndex == i,
        onTap: widget.interactive && !t.isDigit && widget.onTapSign != null ? () => widget.onTapSign!(i) : null,
        onRemove: widget.interactive && selectedSign == i && widget.onRemoveSign != null
            ? () => widget.onRemoveSign!(i)
            : null,
      );
      if (t.isDigit) return tile;
      final keyed = KeyedSubtree(key: _signKeys.putIfAbsent(i, GlobalKey.new), child: tile);
      if (!widget.interactive) return keyed;
      final drag = PlacedDrag(i);
      return SignDraggable(
        data: drag,
        feedback: _TokenTile(tok: t, digits: s.digits, compact: widget.compact, selected: true, lifted: true),
        onCanceledAt: (_) => widget.onDropOutside?.call(drag),
        child: keyed,
      );
    }

    final row = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        for (var i = 0; i < s.length; i++) ...[slot(i), token(i)],
        slot(s.length),
      ],
    );

    final body = Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: widget.compact ? 4 : 12),
        child: FittedBox(fit: BoxFit.scaleDown, child: row),
      ),
    );

    if (!widget.interactive) return body;
    return DragTarget<SignDrag>(
      key: _areaKey,
      onWillAcceptWithDetails: (_) => widget.enabled,
      onMove: (d) => _track(d.data, d.offset),
      onLeave: (_) => setState(() {
        _hoverSlot = null;
        _hoverSign = null;
        _dragInside = false;
      }),
      onAcceptWithDetails: (d) => _accept(d.data),
      builder: (context, candidates, _) => body,
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({
    super.key,
    required this.compact,
    required this.open,
    required this.hover,
    required this.cursor,
    required this.missing,
    required this.hint,
    required this.label,
    this.onTap,
  });

  final bool compact;
  final bool open;
  final bool hover;
  final bool cursor;
  final bool missing;
  final bool hint;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    final h = compact ? 40.0 : 60.0;
    final wide = open || hover || cursor || missing || hint;
    final w = hover ? (compact ? 26.0 : 40.0) : (wide ? (compact ? 16.0 : 26.0) : (compact ? 3.0 : 6.0));
    final color = hover
        ? bp.accent
        : cursor
        ? bp.ink
        : hint
        ? bp.accent
        : open
        ? bp.accent.withValues(alpha: 0.8)
        : bp.faint;
    final reduce = MediaQuery.disableAnimationsOf(context);
    final box = AnimatedContainer(
      duration: reduce ? Duration.zero : const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      width: w,
      height: h * (wide ? 0.8 : 0.5),
      margin: EdgeInsets.symmetric(horizontal: wide ? 2 : 0),
      decoration: hover
          ? BoxDecoration(
              color: bp.accent.withValues(alpha: 0.25),
              border: Border.all(color: bp.accent, width: 2),
            )
          : null,
      child: !hover && wide
          ? CustomPaint(
              painter: _DashedRect(color: color, solid: cursor, width: cursor ? 2 : 1.2),
            )
          : null,
    );
    final tapW = onTap == null || !wide ? w : math.max(w, compact ? 14.0 : 22.0);
    return Semantics(
      button: onTap != null,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: tapW + (wide ? 4 : 0),
          height: h,
          child: Center(child: box),
        ),
      ),
    );
  }
}

class _DashedRect extends CustomPainter {
  _DashedRect({required this.color, required this.solid, required this.width});
  final Color color;
  final bool solid;
  final double width;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;
    final r = Offset.zero & size;
    if (solid) {
      canvas.drawRect(r.deflate(width / 2), p);
      return;
    }
    final path = Path()..addRect(r.deflate(width / 2));
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 6) {
        canvas.drawPath(m.extractPath(d, math.min(d + 3, m.length)), p);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedRect old) => old.color != color || old.solid != solid || old.width != width;
}

class _TokenTile extends StatelessWidget {
  const _TokenTile({
    super.key,
    required this.tok,
    required this.digits,
    required this.compact,
    this.selected = false,
    this.error = false,
    this.replaceHover = false,
    this.ghost = false,
    this.lifted = false,
    this.onTap,
    this.onRemove,
  });

  final Tok tok;
  final List<int> digits;
  final bool compact;
  final bool selected;
  final bool error;
  final bool replaceHover;
  final bool ghost;
  final bool lifted;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    final t = Theme.of(context).textTheme;
    final h = compact ? 40.0 : 60.0;
    final digit = tok.isDigit;
    final bracket = tok.isBracket;
    final w = digit
        ? (compact ? 30.0 : 46.0)
        : bracket
        ? (compact ? 14.0 : 22.0)
        : (compact ? 22.0 : 36.0);
    final base = (compact ? t.titleLarge : t.headlineMedium) ?? const TextStyle(fontSize: 26);
    final color = error
        ? bp.danger
        : selected
        ? bp.onInk
        : tok.kind == TokKind.equals
        ? bp.accent
        : bp.ink;
    final style = base.copyWith(
      color: color,
      fontWeight: digit ? FontWeight.w700 : FontWeight.w600,
      fontSize: (base.fontSize ?? 26) * (bracket ? 1.15 : (digit ? 1 : 0.9)),
      height: 1,
    );
    final label = tok.symbol(digits);
    Widget tile = Container(
      margin: digit ? null : const EdgeInsets.symmetric(horizontal: 1),
      width: w,
      height: digit ? h : h * 0.8,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected
            ? bp.ink
            : replaceHover
            ? bp.accent.withValues(alpha: 0.25)
            : digit
            ? bp.panel
            : bp.deep.withValues(alpha: 0.35),
        border: digit
            ? Border.all(color: error ? bp.danger : bp.ink, width: compact ? 1.2 : 1.6)
            : Border.all(
                color: replaceHover ? bp.accent : (error ? bp.danger : bp.lineSoft),
                width: replaceHover ? 2 : 1,
              ),
        boxShadow: lifted ? [BoxShadow(color: bp.ink.withValues(alpha: 0.25), blurRadius: 8)] : null,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SignGlyph(label, style: style),
      ),
    );
    if (ghost) tile = Opacity(opacity: 0.3, child: tile);
    if (onRemove != null) {
      tile = Stack(
        clipBehavior: Clip.none,
        children: [
          tile,
          Positioned(
            top: -10,
            right: -10,
            child: Tooltip(
              message: context.l10n.removeOperator,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: bp.danger, shape: BoxShape.circle),
                  child: Icon(Icons.close, size: 14, color: bp.onInk, semanticLabel: context.l10n.removeOperator),
                ),
              ),
            ),
          ),
        ],
      );
    }
    if (lifted) return Material(type: MaterialType.transparency, child: tile);
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ExcludeSemantics(child: tile),
      ),
    );
  }
}

class SignDraggable extends StatelessWidget {
  const SignDraggable({
    super.key,
    required this.data,
    required this.feedback,
    required this.child,
    this.childWhenDragging,
    this.onCanceledAt,
  });

  static final active = ValueNotifier<SignDrag?>(null);

  final SignDrag data;
  final Widget feedback;
  final Widget child;
  final Widget? childWhenDragging;

  final ValueChanged<Offset>? onCanceledAt;

  static bool get _touch =>
      defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Widget build(BuildContext context) {
    final lifted = Transform.translate(
      offset: _touch ? const Offset(-22, -64) : const Offset(-22, -22),
      child: Material(type: MaterialType.transparency, child: feedback),
    );
    void started() => active.value = data;
    void ended() => active.value = null;
    void canceled(Velocity _, Offset at) => onCanceledAt?.call(at);
    return _touch
        ? LongPressDraggable<SignDrag>(
            data: data,
            delay: const Duration(milliseconds: 150),
            dragAnchorStrategy: pointerDragAnchorStrategy,
            feedback: lifted,
            childWhenDragging: childWhenDragging,
            onDragStarted: started,
            onDragEnd: (_) => ended(),
            onDraggableCanceled: canceled,
            child: child,
          )
        : Draggable<SignDrag>(
            data: data,
            dragAnchorStrategy: pointerDragAnchorStrategy,
            feedback: lifted,
            childWhenDragging: childWhenDragging,
            onDragStarted: started,
            onDragEnd: (_) => ended(),
            onDraggableCanceled: canceled,
            child: child,
          );
  }
}

class SignGlyph extends StatelessWidget {
  const SignGlyph(this.label, {super.key, this.style});

  final String label;
  final TextStyle? style;

  static const _tex = {'⌊': r'\lfloor', '⌋': r'\rfloor', '⌈': r'\lceil', '⌉': r'\rceil', '|': r'\vert'};

  @override
  Widget build(BuildContext context) {
    final tex = _tex[label];
    if (tex == null) return Text(label, style: style);
    return Math.tex(
      tex,
      mathStyle: MathStyle.text,
      textStyle: style?.copyWith(fontWeight: FontWeight.w400),
      onErrorFallback: (_) => Text(label, style: style),
    );
  }
}
