import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';

abstract final class Validators {
  static String? required(
    String? value,
    AppLocalizations l10n, {
    String? message,
  }) {
    if (value == null || value.trim().isEmpty) {
      return message ?? l10n.fieldRequired;
    }

    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.emailRequired;
    }

    final pattern = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

    if (!pattern.hasMatch(value.trim())) {
      return l10n.emailInvalid;
    }

    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.passwordRequired;
    }

    if (value.length < 8) {
      return l10n.passwordTooShort;
    }

    return null;
  }

  static String? confirmPassword(
    String? value,
    String password,
    AppLocalizations l10n,
  ) {
    if (value == null || value.isEmpty) {
      return l10n.confirmPasswordRequired;
    }

    if (value != password) {
      return l10n.passwordsMismatch;
    }

    return null;
  }

  static String? name(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.nameRequired;
    }

    if (value.trim().length < 2) {
      return l10n.nameTooShort;
    }

    return null;
  }
}
