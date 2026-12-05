import 'package:flutter/material.dart';
import 'package:flutter_ai_app/features/settings/data/repositories/settings_repository.dart';
import 'package:flutter_ai_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter_ai_app/features/settings/presentation/pages/settings_page.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations_en.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final l10n = AppLocalizationsEn();
  late SettingsCubit settingsCubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settingsCubit = SettingsCubit(
      SettingsRepository(await SharedPreferences.getInstance()),
    );
  });

  tearDown(() async {
    await settingsCubit.close();
  });

  Widget wrapPage() {
    return BlocProvider<SettingsCubit>.value(
      value: settingsCubit,
      child: const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SettingsPage(),
      ),
    );
  }

  testWidgets('keeps appearance and language but offers no sign out', (
    tester,
  ) async {
    await tester.pumpWidget(wrapPage());
    await tester.pump();

    expect(find.text(l10n.appearance), findsOneWidget);
    expect(find.text(l10n.language), findsOneWidget);

    expect(find.text(l10n.account), findsNothing);
    expect(find.text(l10n.logout), findsNothing);
    expect(find.byIcon(Icons.logout_rounded), findsNothing);
  });

  testWidgets('language choices still switch the app locale', (tester) async {
    await tester.pumpWidget(wrapPage());
    await tester.pump();

    expect(settingsCubit.state.locale, isNull);

    await tester.tap(find.text(l10n.languageEnglish));
    await tester.pumpAndSettle();

    expect(settingsCubit.state.locale, const Locale('en'));
  });
}
