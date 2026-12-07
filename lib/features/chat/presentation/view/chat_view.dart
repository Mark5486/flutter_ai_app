import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/theme/dark_surface.dart';
import 'package:flutter_ai_app/core/l10n/failure_localizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/di/attachment_locator.dart';
import 'package:flutter_ai_app/core/theme/text_styles.dart';
import 'package:flutter_ai_app/core/widgets/loading_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../attachment/presentation/cubit/attachment_cubit.dart';
import '../../../attachment/presentation/cubit/attachment_state.dart';
import '../../../attachment/presentation/widgets/chat_input_field.dart';
import '../../../audio/presentation/cubit/audio_cubit.dart';
import '../../domain/usecases/get_chat_sessions_use_case.dart';
import '../cubit/chat_actor_cubit.dart';
import '../cubit/chat_actor_state.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../widgets/message_bubble.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/profile_menu_sheet.dart';
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/features/chat/presentation/pages/chat_search_page.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/chat_message.dart';
import 'package:flutter_ai_app/features/chat/presentation/utils/chat_exporter.dart';

part 'widgets/chat_header.dart';
part 'widgets/chat_composer.dart';
part 'widgets/chat_sessions_drawer.dart';
part 'widgets/chat_messages_list.dart';
part 'widgets/chat_profile_avatar_button.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return const DarkSurface(child: _ChatViewContent());
  }
}

class _ChatViewContent extends StatelessWidget {
  const _ChatViewContent();

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ChatCubit, ChatState>(
          listenWhen: _shouldShowError,
          listener: _showError,
        ),
        BlocListener<ChatActorCubit, ChatActorState>(
          listenWhen: (previous, current) => current is ChatActorEditSuccess,
          listener: (context, state) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(context.l10n.messageEditedRegenerating),
                  duration: const Duration(seconds: 3),
                ),
              );
          },
        ),
      ],
      child: Scaffold(
        drawer: const _ChatSessionsDrawer(),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1A1338), Color(0xFF0B0819)],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: const Column(
                  children: [
                    _ChatHeader(),
                    Expanded(child: _ChatMessagesList()),
                    _QuickReplies(),
                    _ChatComposer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool _shouldShowError(ChatState previous, ChatState current) {
    if (current is ChatError) return true;

    if (current is! ChatSuccess) return false;

    final previousSuccess = previous is ChatSuccess ? previous : null;

    return (current.sendError != null &&
            current.sendError != previousSuccess?.sendError) ||
        (current.paginationError != null &&
            current.paginationError != previousSuccess?.paginationError);
  }

  void _showError(BuildContext context, ChatState state) {
    String? message;

    if (state is ChatError) {
      message = state.message;
    } else if (state is ChatSuccess) {
      message = state.sendError ?? state.paginationError;
    }

    if (message == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }
}
