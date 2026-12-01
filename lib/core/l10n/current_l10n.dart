import 'dart:ui';

import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';

class CurrentL10n {
  const CurrentL10n._();

  static Locale _locale = const Locale('ar');

  static Locale get locale => _locale;

  static AppLocalizations get strings => lookupAppLocalizations(_locale);

  static void update(Locale locale) {
    final supported = AppLocalizations.supportedLocales.any(
      (item) => item.languageCode == locale.languageCode,
    );
    if (supported) {
      _locale = Locale(locale.languageCode);
    }
  }
}
