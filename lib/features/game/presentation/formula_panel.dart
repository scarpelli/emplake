import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../../../core/l10n_helpers.dart';
import '../../../core/theme/blueprint.dart';
import '../../../core/widgets/bp_widgets.dart';

class FormulaPanel extends StatefulWidget {
  const FormulaPanel({super.key, required this.latex, this.compact = false, this.footer, this.large = false});

  final String latex;
  final bool compact;
  final bool large;
  final Widget? footer;

  @override
  State<FormulaPanel> createState() => _FormulaPanelState();
}

class _FormulaPanelState extends State<FormulaPanel> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.latex));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    final l = context.l10n;
    final t = Theme.of(context).textTheme;
    final size = widget.compact ? 20.0 : (widget.large ? 34.0 : 28.0);
    final math = Math.tex(
      widget.latex,
      mathStyle: MathStyle.display,
      textStyle: TextStyle(fontSize: size, color: bp.ink),
      onErrorFallback: (e) => Text(widget.latex, style: t.bodyMedium),
    );

    return Semantics(
      label: widget.latex,
      child: Container(
        decoration: BoxDecoration(
          color: bp.panel,
          border: Border.all(color: bp.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 4, 4, 0),
              child: Row(
                children: [
                  Expanded(child: Eyebrow(l.latex, opacity: 0.55)),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(0, 32),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: _copy,
                    icon: Icon(_copied ? Icons.check : Icons.content_copy, size: 16),
                    label: Text(_copied ? l.copied : l.copy, style: t.labelMedium),
                  ),
                ],
              ),
            ),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Padding(
                padding: EdgeInsets.fromLTRB(12, 0, 12, widget.compact ? 10 : 14),
                child: LayoutBuilder(
                  builder: (context, c) => SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: c.maxWidth),
                      child: Center(child: ExcludeSemantics(child: math)),
                    ),
                  ),
                ),
              ),
            ),
            if (widget.footer != null)
              Container(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: bp.lineSoft)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: widget.footer,
              ),
          ],
        ),
      ),
    );
  }
}
