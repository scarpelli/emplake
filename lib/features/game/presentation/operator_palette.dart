import 'package:flutter/material.dart';

import '../../../core/l10n_helpers.dart';
import '../../../core/theme/blueprint.dart';
import '../../../core/widgets/bp_widgets.dart';
import '../application/game_controller.dart';
import '../domain/expr.dart';
import '../domain/strip.dart';
import 'strip_view.dart';

class PaletteKeys {
  final _keys = <Object, GlobalKey>{};
  GlobalKey of(Object symbol) => _keys.putIfAbsent(symbol, GlobalKey.new);

  Offset? globalCenter(Object symbol) {
    final box = _keys[symbol]?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return null;
    return box.localToGlobal(box.size.center(Offset.zero));
  }

  static Object keyOf(Tok t) => t.bracket == Bracket.abs ? const Tok.open(Bracket.abs) : t;
}

String paletteLabel(Tok t) => switch (t.kind) {
  TokKind.binary => t.bin!.label,
  TokKind.prefix => t.un!.label,
  _ => t.symbol(),
};

class OperatorPalette extends StatelessWidget {
  const OperatorPalette({super.key, required this.state, required this.keys, required this.onPick, this.wide = false});

  final GameState state;
  final PaletteKeys keys;
  final ValueChanged<Tok> onPick;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sel = state.selection;
    final playing = state.phase == GamePhase.playing && !state.paused;
    final level = state.level;
    final rules = state.rules;
    final carried = sel is CarrySelection ? sel.tok : null;

    final hint = switch (sel) {
      CarrySelection() => l.paletteCarryHint,
      SlotSelection() => l.paletteSlotHint,
      SignSelection() => l.paletteSignHint,
      null => null,
    };

    final ops = [
      for (final op in BinOp.values)
        if (level.binary.contains(op)) Tok.binary(op),
      const Tok.equals(),
    ];
    final functions = [
      for (final op in [UnOp.neg, UnOp.sqrt, UnOp.cbrt, UnOp.fact])
        if (level.unary.contains(op)) Tok.unary(op),
    ];
    final brackets = [
      const Tok.open(Bracket.paren),
      const Tok.close(Bracket.paren),
      if (level.unary.contains(UnOp.abs)) const Tok.open(Bracket.abs),
      if (level.unary.contains(UnOp.floor)) ...[const Tok.open(Bracket.floor), const Tok.close(Bracket.floor)],
      if (level.unary.contains(UnOp.ceil)) ...[const Tok.open(Bracket.ceil), const Tok.close(Bracket.ceil)],
    ];

    bool allowed(Tok t) {
      final op = t.op;
      if (op is BinOp) return rules.binary.contains(op);
      if (op is UnOp) return rules.unary.contains(op);
      return true;
    }

    String tooltip(Tok t) {
      final sep = context.decimalSeparator;
      final op = t.op;
      if (!allowed(t)) return l.ruleShortForbid(paletteLabel(t));
      return switch (t.kind) {
        TokKind.equals => '=',
        TokKind.binary => '${t.bin!.name(l)} · ${t.bin!.example(sep)}',
        TokKind.prefix || TokKind.postfix => '${t.un!.name(l)} · ${t.un!.example(sep)}',
        TokKind.open when t.bracket == Bracket.paren => l.tipOpenParen,
        TokKind.close when t.bracket == Bracket.paren => l.tipCloseParen,
        TokKind.open when t.bracket == Bracket.abs && op is UnOp => '${op.name(l)} · ${op.example(sep)}',
        TokKind.open when op is UnOp => l.tipOpen(op.name(l)),
        TokKind.close when op is UnOp => l.tipClose(op.name(l)),
        _ => l.toggleParens,
      };
    }

    Widget button(Tok t, {bool small = false}) {
      final ok = playing && allowed(t);
      final btn = _OpButton(
        key: keys.of(PaletteKeys.keyOf(t)),
        label: paletteLabel(t),
        tooltip: tooltip(t),
        enabled: ok,
        struck: !allowed(t),
        active: carried != null && PaletteKeys.keyOf(carried) == PaletteKeys.keyOf(t),
        accent: t.kind == TokKind.equals,
        small: small,
        onTap: () => onPick(t),
      );
      if (!ok) return btn;
      return SignDraggable(data: PaletteDrag(t), feedback: _DragBubble(paletteLabel(t)), child: btn);
    }

    final groups = <(String, List<Tok>, int)>[
      (l.paletteOps, ops, ops.length),
      if (functions.isNotEmpty) (l.paletteFunctions, functions, wide ? functions.length : 4),
      (l.paletteBrackets, brackets, brackets.length),
    ];

    final sections = [
      for (final (title, toks, cols) in groups)
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Eyebrow(title, opacity: 0.6),
            const SizedBox(height: 6),
            _Grid(
              columns: cols,
              small: toks == brackets,
              children: [for (final t in toks) button(t, small: toks == brackets)],
            ),
          ],
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: hint == null
              ? const SizedBox(height: 0, key: ValueKey('none'))
              : Padding(
                  key: ValueKey(hint),
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    hint,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelMedium
                        ?.copyWith(color: context.bp.accent, fontWeight: FontWeight.w600),
                  ),
                ),
        ),
        for (var i = 0; i < sections.length; i++) ...[if (i > 0) const SizedBox(height: 12), sections[i]],
      ],
    );
  }
}

class _DragBubble extends StatelessWidget {
  const _DragBubble(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bp.accent,
        shape: BoxShape.circle,
        border: Border.all(color: bp.accent),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(color: bp.onAccent, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  const _Grid({required this.columns, required this.children, this.small = false});
  final int columns;
  final List<Widget> children;
  final bool small;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      const gap = 6.0;
      final cols = columns.clamp(1, 8);
      final w = (c.maxWidth - gap * (cols - 1)) / cols;
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [for (final child in children) SizedBox(width: w, height: small ? 42 : 46, child: child)],
        ),
      );
    },
  );
}

class _OpButton extends StatelessWidget {
  const _OpButton({
    super.key,
    required this.label,
    required this.tooltip,
    required this.enabled,
    required this.active,
    required this.onTap,
    this.struck = false,
    this.accent = false,
    this.small = false,
  });

  final String label;
  final String tooltip;
  final bool enabled;
  final bool active;
  final bool struck;
  final bool accent;
  final bool small;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    final tone = accent ? bp.accent : bp.ink;
    final fg = active ? bp.onInk : tone;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        enabled: enabled,
        selected: active,
        label: tooltip,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 150),
          opacity: enabled || active ? 1 : 0.35,
          child: Material(
            color: active ? bp.ink : Colors.transparent,
            child: InkWell(
              onTap: enabled ? onTap : null,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: tone.withValues(alpha: accent ? 1 : 0.7),
                    width: accent ? 1.5 : 1,
                  ),
                ),
                child: ExcludeSemantics(
                  child: SignGlyph(
                    label,
                    style: (small ? Theme.of(context).textTheme.titleLarge : Theme.of(context).textTheme.titleMedium)
                        ?.copyWith(
                          color: fg,
                          fontWeight: FontWeight.w600,
                          decoration: struck ? TextDecoration.lineThrough : null,
                          decorationThickness: 2,
                        ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
