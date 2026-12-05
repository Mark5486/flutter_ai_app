import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/chat/presentation/widgets/profile_menu_sheet.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthCubit extends MockCubit<AuthState> implements AuthCubit {}

const _user = UserEntity(
  uid: 'user-1',
  email: 'mark@example.com',
  displayName: 'Mark',
  provider: AuthProvider.email,
);

void main() {
  late MockAuthCubit authCubit;

  setUp(() {
    authCubit = MockAuthCubit();
    whenListen(
      authCubit,
      const Stream<AuthState>.empty(),
      initialState: const Authenticated(_user),
    );
    when(() => authCubit.currentUser).thenReturn(_user);
    when(() => authCubit.logout()).thenAnswer((_) async {});
  });

  Widget wrapSheet() {
    return BlocProvider<AuthCubit>.value(
      value: authCubit,
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routes: {
          AppRoutes.register:
              (_) => const Scaffold(body: Text('register-page')),
        },
        home: const Scaffold(body: ProfileMenuSheet()),
      ),
    );
  }

  testWidgets('shows the account header, change photo and sign out only', (
    tester,
  ) async {
    await tester.pumpWidget(wrapSheet());
    await tester.pump();

    expect(find.text('Mark'), findsOneWidget);
    expect(find.text('mark@example.com'), findsOneWidget);
    expect(find.byIcon(Icons.add_a_photo_rounded), findsOneWidget);
    expect(find.byIcon(Icons.logout_rounded), findsOneWidget);

    expect(find.byIcon(Icons.translate_rounded), findsNothing);
    expect(find.text('English'), findsNothing);
  });

  testWidgets('tapping sign out logs out and lands on the register page', (
    tester,
  ) async {
    await tester.pumpWidget(wrapSheet());
    await tester.pump();

    await tester.tap(find.byIcon(Icons.logout_rounded));
    await tester.pumpAndSettle();

    verify(() => authCubit.logout()).called(1);
    expect(find.text('register-page'), findsOneWidget);
  });
}
