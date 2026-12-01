import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/settings_repository.dart';
import '../../domain/entities/app_settings.dart';

class SettingsState extends Equatable {
  const SettingsState(this.settings);

  final AppSettings settings;

  ThemeMode get themeMode => settings.themeMode;

  Locale? get locale => settings.locale;

  @override
  List<Object?> get props => [settings];
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._repository) : super(SettingsState(_repository.load()));

  final SettingsRepository _repository;

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == state.themeMode) {
      return;
    }

    await _apply(state.settings.copyWith(themeMode: mode));
  }

  Future<void> setLanguage(String? languageCode) async {
    final next =
        languageCode == null
            ? state.settings.copyWith(clearLocale: true)
            : state.settings.copyWith(locale: Locale(languageCode));

    if (next.locale == state.locale) {
      return;
    }

    await _apply(next);
  }

  Future<void> _apply(AppSettings settings) async {
    emit(SettingsState(settings));
    await _repository.save(settings);
  }
}
