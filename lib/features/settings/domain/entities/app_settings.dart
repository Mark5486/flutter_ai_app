import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppSettings extends Equatable {
  const AppSettings({this.themeMode = ThemeMode.dark, this.locale});

  final ThemeMode themeMode;
  final Locale? locale;

  bool get followsSystemLanguage => locale == null;

  AppSettings copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    bool? clearLocale,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      locale: clearLocale == true ? null : (locale ?? this.locale),
    );
  }

  @override
  List<Object?> get props => [themeMode, locale];
}
