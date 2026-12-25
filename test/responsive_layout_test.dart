import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/theme/app_theme.dart';
import 'package:flutter_ai_app/features/attachment/presentation/cubit/attachment_cubit.dart';
import 'package:flutter_ai_app/features/attachment/presentation/cubit/attachment_state.dart';
import 'package:flutter_ai_app/features/audio/presentation/cubit/audio_cubit.dart';
import 'package:flutter_ai_app/features/audio/presentation/cubit/audio_state.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/auth/presentation/screen/views/home_view.dart';
import 'package:flutter_ai_app/features/auth/presentation/screen/views/login_view.dart';
import 'package:flutter_ai_app/features/auth/presentation/screen/views/register_view.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/chat_message.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/message_source.dart';
import 'package:flutter_ai_app/features/chat/presentation/cubit/chat_actor_cubit.dart';
import 'package:flutter_ai_app/features/chat/presentation/cubit/chat_actor_state.dart';
import 'package:flutter_ai_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter_ai_app/features/chat/presentation/cubit/chat_state.dart';
import 'package:flutter_ai_app/features/chat/presentation/view/chat_view.dart';
import 'package:flutter_ai_app/features/reports/domain/usecases/submit_report_usecase.dart';
import 'package:flutter_ai_app/features/reports/presentation/cubit/report_cubit.dart';
import 'package:flutter_ai_app/features/settings/data/repositories/settings_repository.dart';
import 'package:flutter_ai_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter_ai_app/features/settings/presentation/pages/settings_page.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/mock_chat_repository.dart';
import 'helpers/mock_reports_repository.dart';

class MockAuth extends MockCubit<AuthState> implements AuthCubit {}

class MockChat extends MockCubit<ChatState> implements ChatCubit {}

class MockActor extends MockCubit<ChatActorState> implements ChatActorCubit {}

class MockAttach extends MockCubit<AttachmentState>
    implements AttachmentCubit {}

class MockAudio extends MockCubit<AudioState> implements AudioCubit {}

void main() {
  final sizes = <String, Size>{
    's320': const Size(320, 568),
    'p360': const Size(360, 640),
    'p412': const Size(412, 915),
    'l640': const Size(915, 412),
    't800': const Size(800, 1280),
    'w1280': const Size(1280, 800),
    'w1920': const Size(1920, 1080),
  };
  final long = 'نص طويل جدا ' * 40;
  final messages = [
    fakeChatMessage(id: '1', text: long, sender: MessageSender.user),
    fakeChatMessage(
      id: '2',
      text:
          '## Title\n\n${'word ' * 80}\n\n```dart\nfinal x = veryLongVariableName + anotherVeryLongVariableName + yetAnotherVeryLongVariableName;\n```',
      sender: MessageSender.ai,
      thoughts: long,
      sources: const [
        MessageSource(
          title: 'ويكيبيديا موسوعة طويلة جدا جدا جدا جدا',
          url: 'https://ar.wikipedia.org/a',
        ),
        MessageSource(title: 'x', url: 'https://example.com/b'),
      ],
    ),
    fakeChatMessage(
      id: '3',
      text: 'hi',
      sender: MessageSender.user,
      status: MessageStatus.failed,
    ),
  ];

  late SettingsCubit settings;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = SettingsCubit(
      SettingsRepository(await SharedPreferences.getInstance()),
    );
  });

  bool emptyChat = false;
  double keyboard = 0;

  tearDown(() async {
    await settings.close();
  });

  Widget app(
    Widget child, {
    required Locale locale,
    required ThemeMode mode,
    required double scale,
  }) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsCubit>.value(value: settings),
        BlocProvider<AuthCubit>.value(
          value: () {
            final c = MockAuth();
            whenListen(
              c,
              const Stream<AuthState>.empty(),
              initialState: Unauthenticated(),
            );
            return c;
          }(),
        ),
        BlocProvider<ChatCubit>.value(
          value: () {
            final c = MockChat();
            whenListen(
              c,
              const Stream<ChatState>.empty(),
              initialState: ChatSuccess(
                messages: emptyChat ? const [] : messages,
                chatId: 'c',
                hasMore: false,
              ),
            );
            return c;
          }(),
        ),
        BlocProvider<ChatActorCubit>.value(
          value: () {
            final c = MockActor();
            whenListen(
              c,
              const Stream<ChatActorState>.empty(),
              initialState: const ChatActorInitial(),
            );
            return c;
          }(),
        ),
        BlocProvider<ReportCubit>.value(
          value: () {
            final c = ReportCubit(SubmitReportUseCase(MockReportsRepository()));
            addTearDown(c.close);
            return c;
          }(),
        ),
        BlocProvider<AttachmentCubit>.value(
          value: () {
            final c = MockAttach();
            whenListen(
              c,
              const Stream<AttachmentState>.empty(),
              initialState: AttachmentIdle(),
            );
            return c;
          }(),
        ),
        BlocProvider<AudioCubit>.value(
          value: () {
            final c = MockAudio();
            whenListen(
              c,
              const Stream<AudioState>.empty(),
              initialState: AudioIdle(),
            );
            return c;
          }(),
        ),
      ],
      child: MaterialApp(
        locale: locale,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: mode,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder:
            (context, c) => MediaQuery.withClampedTextScaling(
              minScaleFactor: scale,
              maxScaleFactor: scale,
              child: c!,
            ),
        home: child,
      ),
    );
  }

  final screens = <String, Widget>{
    'login': const LoginView(),
    'register': const RegisterView(),
    'home': const HomeView(),
    'settings': const SettingsPage(),
    'chat': const ChatView(),
  };

  for (final s in screens.entries) {
    for (final z in sizes.entries) {
      for (final loc in ['ar', 'en']) {
        for (final mode in [ThemeMode.light, ThemeMode.dark]) {
          for (final scale in [1.0, 1.4]) {
            testWidgets('${s.key} ${z.key} $loc ${mode.name} x$scale', (
              tester,
            ) async {
              tester.view.physicalSize = z.value;
              tester.view.devicePixelRatio = 1;
              addTearDown(tester.view.reset);
              await tester.pumpWidget(
                app(s.value, locale: Locale(loc), mode: mode, scale: scale),
              );
              await tester.pump(const Duration(seconds: 2));
              expect(tester.takeException(), isNull);
            });
          }
        }
      }
    }
  }

  for (final z in sizes.entries) {
    for (final loc in ['ar', 'en']) {
      for (final variant in ['empty', 'keyboard', 'emptykeyboard']) {
        testWidgets('chat-$variant ${z.key} $loc', (tester) async {
          emptyChat = variant.startsWith('empty');
          keyboard = variant.endsWith('keyboard') ? z.value.height * 0.45 : 0;
          addTearDown(() {
            emptyChat = false;
            keyboard = 0;
          });
          tester.view.physicalSize = z.value;
          tester.view.devicePixelRatio = 1;
          tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
          addTearDown(tester.view.reset);
          await tester.pumpWidget(
            app(
              const ChatView(),
              locale: Locale(loc),
              mode: ThemeMode.dark,
              scale: 1.4,
            ),
          );
          await tester.pump(const Duration(seconds: 2));
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
