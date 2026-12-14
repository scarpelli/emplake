import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../features/settings/settings_controller.dart';
import '../l10n_helpers.dart';
import '../theme/blueprint.dart';

class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.opacity = 0.7, this.color});

  final String text;
  final double opacity;
  final Color? color;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: Theme.of(context).textTheme.labelSmall
        ?.copyWith(letterSpacing: 1.5, color: (color ?? context.bp.ink).withValues(alpha: opacity)),
  );
}

class PageTitle extends StatelessWidget {
  const PageTitle({super.key, required this.eyebrow, required this.title, this.trailing, this.leading});

  final String eyebrow;
  final String title;
  final Widget? trailing;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (leading != null) ...[leading!, const SizedBox(width: 16)],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Eyebrow(eyebrow),
              const SizedBox(height: 4),
              Text(title, style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class BoxIconButton extends StatelessWidget {
  const BoxIconButton({super.key, required this.icon, required this.onPressed, required this.tooltip, this.size = 44});

  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(border: Border.all(color: bp.line)),
            alignment: Alignment.center,
            child: Icon(icon, size: 20, color: onPressed == null ? bp.faint : bp.ink),
          ),
        ),
      ),
    );
  }
}

class SoundToggle extends ConsumerWidget {
  const SoundToggle({super.key, this.size = 44});
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(settingsProvider.select((s) => s.anySound));
    final l = context.l10n;
    return BoxIconButton(
      icon: on ? Icons.volume_up_outlined : Icons.volume_off_outlined,
      tooltip: on ? l.soundOn : l.soundOff,
      size: size,
      onPressed: () => ref.read(settingsProvider.notifier).toggleSound(),
    );
  }
}

class LiveValuesToggle extends ConsumerWidget {
  const LiveValuesToggle({super.key, this.size = 44});
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(settingsProvider.select((s) => s.showLiveValues));
    final l = context.l10n;
    return BoxIconButton(
      icon: on ? Icons.visibility_outlined : Icons.visibility_off_outlined,
      tooltip: on ? l.liveValuesHide : l.liveValuesShow,
      size: size,
      onPressed: () => ref.read(settingsProvider.notifier).toggleLiveValues(),
    );
  }
}

class SelectTile extends StatelessWidget {
  const SelectTile({
    super.key,
    required this.selected,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(12),
    this.enabled = true,
  });

  final bool selected;
  final bool enabled;
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    final fg = selected ? bp.onInk : bp.ink;
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: selected ? bp.ink : Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: padding,
            decoration: BoxDecoration(border: Border.all(color: selected ? bp.ink : bp.line)),
            child: DefaultTextStyle.merge(
              style: TextStyle(color: fg),
              child: IconTheme.merge(
                data: IconThemeData(color: fg),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BpLoader extends StatelessWidget {
  const BpLoader({super.key, this.label, this.size = 44});

  final String? label;
  final double size;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LoadingAnimationWidget.hexagonDots(color: bp.ink, size: size),
          if (label != null) ...[const SizedBox(height: 16), Eyebrow(label!)],
        ],
      ),
    );
  }
}

class LanguageFlag extends StatelessWidget {
  const LanguageFlag(this.languageCode, {super.key, this.width = 28, this.height = 20});

  final String languageCode;
  final double width;
  final double height;

  static const _countries = {
    'ar': 'SA',
    'bn': 'BD',
    'zh': 'CN',
    'de': 'DE',
    'en': 'US',
    'fil': 'PH',
    'fr': 'FR',
    'hi': 'IN',
    'id': 'ID',
    'it': 'IT',
    'jv': 'ID',
    'ja': 'JP',
    'ko': 'KR',
    'ml': 'IN',
    'pnb': 'PK',
    'pl': 'PL',
    'pt': 'BR',
    'ru': 'RU',
    'es': 'ES',
    'ta': 'IN',
    'tr': 'TR',
    'ur': 'PK',
    'vi': 'VN',
  };

  static const _names = {
    'ar': 'العربية',
    'bn': 'বাংলা',
    'zh': '中文',
    'de': 'Deutsch',
    'en': 'English',
    'fil': 'Filipino',
    'fr': 'Français',
    'hi': 'हिन्दी',
    'id': 'Bahasa Indonesia',
    'it': 'Italiano',
    'jv': 'Basa Jawa',
    'ja': '日本語',
    'ko': '한국어',
    'ml': 'മലയാളം',
    'pnb': 'پنجابی',
    'pl': 'Polski',
    'pt': 'Português',
    'ru': 'Русский',
    'es': 'Español',
    'ta': 'தமிழ்',
    'tr': 'Türkçe',
    'ur': 'اردو',
    'vi': 'Tiếng Việt',
  };

  static String countryFor(String lang) => _countries[lang] ?? 'US';

  static String nativeName(String lang) => _names[lang] ?? 'English';

  @override
  Widget build(BuildContext context) => CountryFlag.fromCountryCode(
    countryFor(languageCode),
    theme: ImageTheme(width: width, height: height, shape: const Rectangle()),
  );
}

Future<void> showLanguagePicker(BuildContext context) {
  final wide = MediaQuery.sizeOf(context).width >= 600;
  if (wide) {
    return showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640, maxHeight: 620),
          child: const Padding(padding: EdgeInsets.all(20), child: _LanguageSheet()),
        ),
      ),
    );
  }
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8),
      child: const SafeArea(
        child: Padding(padding: EdgeInsets.fromLTRB(16, 0, 16, 16), child: _LanguageSheet()),
      ),
    ),
  );
}

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet();

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Eyebrow(context.l10n.languageSection),
      const SizedBox(height: 12),
      Flexible(
        child: SingleChildScrollView(child: LanguageGrid(onPicked: () => Navigator.of(context).pop())),
      ),
    ],
  );
}

class LanguageGrid extends ConsumerWidget {
  const LanguageGrid({super.key, this.onPicked});

  final VoidCallback? onPicked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = Localizations.localeOf(context).languageCode;
    return LayoutBuilder(
      builder: (context, c) {
        final columns = (c.maxWidth / 180).floor().clamp(2, 4);
        final width = (c.maxWidth - (columns - 1) * 8) / columns;
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final locale in supportedLocales)
              SizedBox(
                width: width,
                child: Semantics(
                  button: true,
                  selected: current == locale.languageCode,
                  label: LanguageFlag.nativeName(locale.languageCode),
                  excludeSemantics: true,
                  child: SelectTile(
                    selected: current == locale.languageCode,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    onTap: () {
                      ref.read(settingsProvider.notifier).setLocale(locale);
                      onPicked?.call();
                    },
                    child: Row(
                      children: [
                        LanguageFlag(locale.languageCode),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(LanguageFlag.nativeName(locale.languageCode), maxLines: 1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key, this.size = 44});
  final double size;

  @override
  Widget build(BuildContext context) {
    final bp = context.bp;
    final code = Localizations.localeOf(context).languageCode;
    final name = LanguageFlag.nativeName(code);
    return Semantics(
      button: true,
      label: '${context.l10n.languageSection}: $name',
      excludeSemantics: true,
      child: Tooltip(
        message: name,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => showLanguagePicker(context),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(border: Border.all(color: bp.line)),
              alignment: Alignment.center,
              child: LanguageFlag(code, width: size * 0.55, height: size * 0.39),
            ),
          ),
        ),
      ),
    );
  }
}

class LanguagePicker extends StatelessWidget {
  const LanguagePicker({super.key, this.expanded = false});

  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final name = LanguageFlag.nativeName(code);
    return Semantics(
      button: true,
      label: '${context.l10n.languageSection}: $name',
      excludeSemantics: true,
      child: SelectTile(
        selected: false,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        onTap: () => showLanguagePicker(context),
        child: Row(
          mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
          children: [
            LanguageFlag(code),
            const SizedBox(width: 10),
            if (expanded) Expanded(child: Text(name)) else Text(name),
            const SizedBox(width: 6),
            const Icon(Icons.expand_more, size: 20),
          ],
        ),
      ),
    );
  }
}

class ContentWidth extends StatelessWidget {
  const ContentWidth({super.key, required this.child, this.maxWidth = 560});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
