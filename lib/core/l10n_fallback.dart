import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

const _borrowed = {'jv': Locale('id'), 'pnb': Locale('ur')};

class BorrowedMaterialLocalizations extends LocalizationsDelegate<MaterialLocalizations> {
  const BorrowedMaterialLocalizations();

  @override
  bool isSupported(Locale locale) => _borrowed.containsKey(locale.languageCode);

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(_borrowed[locale.languageCode]!);

  @override
  bool shouldReload(covariant LocalizationsDelegate<MaterialLocalizations> old) => false;
}

class BorrowedCupertinoLocalizations extends LocalizationsDelegate<CupertinoLocalizations> {
  const BorrowedCupertinoLocalizations();

  @override
  bool isSupported(Locale locale) => _borrowed.containsKey(locale.languageCode);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      GlobalCupertinoLocalizations.delegate.load(_borrowed[locale.languageCode]!);

  @override
  bool shouldReload(covariant LocalizationsDelegate<CupertinoLocalizations> old) => false;
}

class BorrowedWidgetsLocalizations extends LocalizationsDelegate<WidgetsLocalizations> {
  const BorrowedWidgetsLocalizations();

  @override
  bool isSupported(Locale locale) => _borrowed.containsKey(locale.languageCode);

  @override
  Future<WidgetsLocalizations> load(Locale locale) =>
      SynchronousFuture(_Widgets(_borrowed[locale.languageCode]!.languageCode == 'ur'));

  @override
  bool shouldReload(covariant LocalizationsDelegate<WidgetsLocalizations> old) => false;
}

class _Widgets extends DefaultWidgetsLocalizations {
  const _Widgets(this.rtl);
  final bool rtl;

  @override
  TextDirection get textDirection => rtl ? TextDirection.rtl : TextDirection.ltr;
}
