import 'package:flutter/material.dart';
import 'package:flutter_ai_app/features/settings/data/repositories/settings_repository.dart';
import 'package:flutter_ai_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SettingsRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    repository = SettingsRepository(await SharedPreferences.getInstance());
  });

  group('SettingsCubit', () {
    test('starts dark and following the system language', () {
      final cubit = SettingsCubit(repository);
      addTearDown(cubit.close);

      expect(cubit.state.themeMode, ThemeMode.dark);
      expect(cubit.state.settings.followsSystemLanguage, isTrue);
    });

    test('changing the theme persists it for the next launch', () async {
      final cubit = SettingsCubit(repository);
      addTearDown(cubit.close);

      await cubit.setThemeMode(ThemeMode.light);

      expect(cubit.state.themeMode, ThemeMode.light);
      expect(SettingsCubit(repository).state.themeMode, ThemeMode.light);
    });

    test('changing the language persists it and can be reset', () async {
      final cubit = SettingsCubit(repository);
      addTearDown(cubit.close);

      await cubit.setLanguage('en');
      expect(cubit.state.locale, const Locale('en'));
      expect(SettingsCubit(repository).state.locale, const Locale('en'));

      await cubit.setLanguage(null);
      expect(cubit.state.settings.followsSystemLanguage, isTrue);
      expect(
        SettingsCubit(repository).state.settings.followsSystemLanguage,
        isTrue,
      );
    });

    test('setting the value it already has does not emit again', () async {
      final cubit = SettingsCubit(repository);
      addTearDown(cubit.close);

      var emissions = 0;
      final subscription = cubit.stream.listen((_) => emissions++);
      addTearDown(subscription.cancel);

      await cubit.setThemeMode(ThemeMode.dark);

      expect(emissions, 0);
    });
  });
}
