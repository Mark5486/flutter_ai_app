import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/local_storage_keys.dart';
import '../../domain/entities/app_settings.dart';

class SettingsRepository {
  const SettingsRepository(this._preferences);

  final SharedPreferences _preferences;

  AppSettings load() {
    return AppSettings(
      themeMode: _themeModeFromName(
        _preferences.getString(LocalStorageKeys.themeMode),
      ),
      locale: _localeFromCode(_preferences.getString(LocalStorageKeys.locale)),
    );
  }

  Future<void> save(AppSettings settings) async {
    await _preferences.setString(
      LocalStorageKeys.themeMode,
      settings.themeMode.name,
    );

    final code = settings.locale?.languageCode;
    if (code == null) {
      await _preferences.remove(LocalStorageKeys.locale);
    } else {
      await _preferences.setString(LocalStorageKeys.locale, code);
    }
  }

  static ThemeMode _themeModeFromName(String? name) {
    return switch (name) {
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.dark,
    };
  }

  static Locale? _localeFromCode(String? code) {
    if (code == null || code.isEmpty) {
      return null;
    }

    return Locale(code);
  }
}
