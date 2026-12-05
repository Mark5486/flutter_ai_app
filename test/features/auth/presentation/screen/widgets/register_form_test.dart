import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/auth/presentation/screen/widgets/register_form.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class MockAuthCubit extends MockCubit<AuthState> implements AuthCubit {}

void main() {
  late MockAuthCubit authCubit;

  setUp(() {
    authCubit = MockAuthCubit();
    whenListen(
      authCubit,
      const Stream<AuthState>.empty(),
      initialState: AuthInitial(),
    );
  });

  Widget wrapForm() {
    return BlocProvider<AuthCubit>.value(
      value: authCubit,
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routes: {
          AppRoutes.login: (_) => const Scaffold(body: Text('login-page')),
        },
        home: const Scaffold(
          body: SingleChildScrollView(child: RegisterForm()),
        ),
      ),
    );
  }

  testWidgets('the register form offers a way back to the login page', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(wrapForm());
    await tester.pump();

    final loginButton = find.byKey(const Key('register-go-to-login'));
    expect(loginButton, findsOneWidget);

    await tester.tap(loginButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('login-page'), findsOneWidget);
  });
}
