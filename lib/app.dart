import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/audio/sound_service.dart';
import 'core/firebase_ui_labels.dart';
import 'core/l10n_fallback.dart';
import 'core/router.dart';
import 'core/theme/app_theme.dart';
import 'core/web/theme_chrome.dart';
import 'features/settings/settings_controller.dart';
import 'l10n/app_localizations.dart';

class EmplakeApp extends ConsumerWidget {
  const EmplakeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(routerProvider);
    ref.watch(soundProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      routerConfig: router,
      themeMode: settings.themeMode,
      theme: buildTheme(settings, Brightness.light),
      darkTheme: buildTheme(settings, Brightness.dark),
      locale: settings.locale,
      supportedLocales: supportedLocales,
      localizationsDelegates: const [
        BorrowedMaterialLocalizations(),
        BorrowedCupertinoLocalizations(),
        BorrowedWidgetsLocalizations(),
        AppLocalizations.delegate,
        AppFirebaseUILocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final scale = mq.textScaler.scale(1) * settings.fontScale;
        return ThemeChrome(
          seed: settings.seed,
          brightness: switch (settings.themeMode) {
            ThemeMode.light => Brightness.light,
            ThemeMode.dark => Brightness.dark,
            ThemeMode.system => mq.platformBrightness,
          },
          child: MediaQuery(
            data: mq.copyWith(
              textScaler: TextScaler.linear(scale),
              disableAnimations: mq.disableAnimations || settings.reduceMotion,
            ),
            child: Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: (_) => ref.read(soundProvider).onFirstGesture(),
              child: child!,
            ),
          ),
        );
      },
    );
  }
}
