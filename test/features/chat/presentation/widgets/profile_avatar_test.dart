import 'dart:convert';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/chat/presentation/widgets/profile_avatar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:mocktail/mocktail.dart';

class MockAuthCubit extends MockCubit<AuthState> implements AuthCubit {}

String _tinyJpegBase64() {
  final image = img.Image(width: 8, height: 8);
  img.fill(image, color: img.ColorRgb8(200, 40, 40));
  return base64Encode(img.encodeJpg(image));
}

void main() {
  late MockAuthCubit authCubit;

  setUp(() {
    authCubit = MockAuthCubit();
  });

  Widget wrap({UserEntity? user}) {
    whenListen(
      authCubit,
      const Stream<AuthState>.empty(),
      initialState: user == null ? Unauthenticated() : Authenticated(user),
    );
    when(() => authCubit.currentUser).thenReturn(user);

    return BlocProvider<AuthCubit>.value(
      value: authCubit,
      child: const MaterialApp(
        home: Scaffold(body: Center(child: ProfileAvatar(size: 42))),
      ),
    );
  }

  testWidgets('renders the custom photo stored as base64', (tester) async {
    await tester.pumpWidget(
      wrap(
        user: UserEntity(
          uid: 'u1',
          email: 'mark@example.com',
          provider: AuthProvider.email,
          photoBase64: _tinyJpegBase64(),
        ),
      ),
    );
    await tester.pump();

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<MemoryImage>());
    expect(find.byIcon(Icons.smart_toy_rounded), findsNothing);
  });

  testWidgets('prefers the custom photo over the provider photo', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        user: UserEntity(
          uid: 'u1',
          email: 'mark@example.com',
          provider: AuthProvider.google,
          photoUrl: 'https://example.com/provider-photo.png',
          photoBase64: _tinyJpegBase64(),
        ),
      ),
    );
    await tester.pump();

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<MemoryImage>());
  });

  testWidgets('uses the provider photo when there is no custom one', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        user: const UserEntity(
          uid: 'u1',
          email: 'mark@example.com',
          provider: AuthProvider.google,
          photoUrl: 'https://example.com/provider-photo.png',
        ),
      ),
    );
    await tester.pump();

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<NetworkImage>());
  });

  testWidgets('falls back to the robot when there is no photo', (tester) async {
    await tester.pumpWidget(
      wrap(
        user: const UserEntity(
          uid: 'u1',
          email: 'mark@example.com',
          provider: AuthProvider.email,
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.smart_toy_rounded), findsOneWidget);
  });

  testWidgets('falls back to the robot when the stored photo is corrupt', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        user: const UserEntity(
          uid: 'u1',
          email: 'mark@example.com',
          provider: AuthProvider.email,
          photoBase64: 'not-a-valid-base64-image',
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.smart_toy_rounded), findsOneWidget);
  });
}
