import 'package:flutter_ai_app/core/theme/dark_surface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/di/attachment_locator.dart';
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
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/chat/presentation/pages/chat_search_page.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/chat_message.dart';
import 'package:flutter_ai_app/features/chat/presentation/utils/chat_exporter.dart';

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

class _ChatHeader extends StatelessWidget {
  const _ChatHeader();

  @override
  Widget build(BuildContext context) {
    final chatState = context.select<ChatCubit, ChatState>(
      (cubit) => cubit.state,
    );
    final chatId = chatState is ChatSuccess ? chatState.chatId : '';

    final exportAction =
        chatId.isEmpty ? null : () => _export(context, chatState);
    final searchAction =
        chatId.isEmpty
            ? null
            : () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => ChatSearchPage(chatId: chatId),
              ),
            );
    void openSettings() => Navigator.pushNamed(context, AppRoutes.settings);

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 560;

        return Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.menu_rounded),
                tooltip: context.l10n.previousChats,
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
              if (!compact) ...[
                const SizedBox(width: 4),
                const _ProfileAvatar(size: 42, showRobot: true),
              ] else ...[
                const _ProfileAvatar(size: 32, showRobot: false),
              ],
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.assistantName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.circle,
                          color: Color(0xFF00D4A0),
                          size: 8,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            context.l10n.onlineNow,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white60,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (compact)
                PopupMenuButton<VoidCallback>(
                  icon: const Icon(Icons.more_vert_rounded),
                  onSelected: (action) => action(),
                  itemBuilder:
                      (context) => [
                        if (exportAction != null)
                          PopupMenuItem<VoidCallback>(
                            value: exportAction,
                            child: Text(context.l10n.exportChat),
                          ),
                        if (searchAction != null)
                          PopupMenuItem<VoidCallback>(
                            value: searchAction,
                            child: Text(context.l10n.searchChat),
                          ),
                        PopupMenuItem<VoidCallback>(
                          value: openSettings,
                          child: Text(context.l10n.settings),
                        ),
                      ],
                )
              else ...[
                IconButton(
                  icon: const Icon(Icons.ios_share_rounded, size: 20),
                  tooltip: context.l10n.exportChat,
                  onPressed: exportAction,
                ),
                IconButton(
                  icon: const Icon(Icons.search_rounded, size: 20),
                  tooltip: context.l10n.searchChat,
                  onPressed: searchAction,
                ),
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.settings_outlined, size: 18),
                  ),
                  tooltip: context.l10n.settings,
                  onPressed: openSettings,
                ),
              ],
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add_comment_outlined, size: 18),
                ),
                tooltip: context.l10n.newChat,
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    '/chat',
                    arguments: '',
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _export(BuildContext context, ChatState state) async {
    final messenger = ScaffoldMessenger.of(context);
    final failureText = context.l10n.exportFailed;
    final messages =
        state is ChatSuccess ? state.messages : const <ChatMessage>[];

    final exported = await exportConversationAsHtml(
      messages: messages,
      title: context.l10n.assistantName,
    );

    if (!exported) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failureText)));
    }
  }
}

class _ChatComposer extends StatelessWidget {
  const _ChatComposer();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatCubit, ChatState>(
      listenWhen: (previous, current) {
        final wasSending = previous is ChatSuccess ? previous.isSending : false;
        final isSending = current is ChatSuccess ? current.isSending : false;

        return wasSending && !isSending;
      },
      listener: (context, state) {
        final attachmentCubit = context.read<AttachmentCubit>();
        final isAttachmentUploading =
            attachmentCubit.state is AttachmentUploading;

        final sendError =
            state is ChatSuccess
                ? state.sendError
                : state is ChatError
                ? state.message
                : null;

        if (sendError != null) {
          if (isAttachmentUploading) attachmentCubit.uploadFailed(sendError);
        } else {
          if (isAttachmentUploading) attachmentCubit.resetAttachment();
          context.read<AudioCubit>().resetAudio();
        }
      },
      child: BlocBuilder<ChatCubit, ChatState>(
        buildWhen: (previous, current) {
          final wasSending =
              previous is ChatSuccess ? previous.isSending : false;
          final isSending = current is ChatSuccess ? current.isSending : false;

          return wasSending != isSending;
        },
        builder: (context, state) {
          final isSending = state is ChatSuccess && state.isSending;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSending)
                const LinearProgressIndicator(
                  minHeight: 2,
                  color: Color(0xFF9F7BFF),
                  backgroundColor: Color(0xFF1E1840),
                ),
              IgnorePointer(
                ignoring: isSending,
                child: Opacity(
                  opacity: isSending ? 0.6 : 1,
                  child: ChatInputField(
                    onSendMessage: (
                      text,
                      attachment,
                      audio,
                      webSearch,
                      thinking,
                    ) {
                      final message = text.trim();

                      if (message.isEmpty &&
                          attachment == null &&
                          audio == null) {
                        return;
                      }

                      if (attachment != null) {
                        context.read<AttachmentCubit>().startUploading();
                      }

                      context.read<ChatCubit>().sendMessage(
                        message,
                        attachment: attachment,
                        audio: audio,
                        webSearch: webSearch,
                        thinking: thinking,
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ChatSessionsDrawer extends StatelessWidget {
  const _ChatSessionsDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF151230),
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.history),
              title: Text(
                context.l10n.previousChats,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(),
            Expanded(
              child: StreamBuilder(
                stream: getIt<GetChatSessionsUseCase>()(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final result = snapshot.data;

                  if (result == null) {
                    return const SizedBox.shrink();
                  }

                  return result.fold(
                    (failure) => Center(child: Text(failure.message)),
                    (sessions) {
                      if (sessions.isEmpty) {
                        return Center(
                          child: Text(context.l10n.noPreviousChats),
                        );
                      }

                      return ListView.builder(
                        itemCount: sessions.length,
                        itemBuilder: (context, index) {
                          final session = sessions[index];
                          final id = session.id;
                          final title = session.title;

                          return ListTile(
                            leading: const Icon(Icons.chat_bubble_outline),
                            title: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            onTap:
                                id.isEmpty
                                    ? null
                                    : () {
                                      Navigator.pop(context);
                                      Navigator.pushReplacementNamed(
                                        context,
                                        '/chat',
                                        arguments: id,
                                      );
                                    },
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessagesList extends StatefulWidget {
  const _ChatMessagesList();

  @override
  State<_ChatMessagesList> createState() => _ChatMessagesListState();
}

class _ChatMessagesListState extends State<_ChatMessagesList> {
  static const _loadMoreTriggerOffset = 200.0;

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;
    final distanceToOldestMessages = position.maxScrollExtent - position.pixels;

    if (distanceToOldestMessages <= _loadMoreTriggerOffset) {
      context.read<ChatCubit>().loadMoreMessages();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        if (state is ChatLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ChatError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(state.message, textAlign: TextAlign.center),
            ),
          );
        }

        if (state is ChatSuccess) {
          return _buildMessages(state);
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildMessages(ChatSuccess state) {
    if (state.messages.isEmpty) {
      return const _EmptyChatState();
    }

    final showFooter = state.isLoadingMore || state.paginationError != null;

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: state.messages.length + (showFooter ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.messages.length) {
          if (state.isLoadingMore) {
            return const _LoadingOlderMessagesIndicator();
          }

          return _LoadOlderMessagesError(
            message: state.paginationError!,
            onRetry: () {
              context.read<ChatCubit>().loadMoreMessages();
            },
          );
        }

        final message = state.messages[index];

        return MessageBubble(
          message: message,
          chatId: state.chatId,
          onRetry:
              message.isFailed
                  ? () {
                    context.read<ChatCubit>().retryMessage(message.id);
                  }
                  : null,
        );
      },
    );
  }
}

class _EmptyChatState extends StatelessWidget {
  const _EmptyChatState();

  static List<String> _suggestions(BuildContext context) => [
    context.l10n.suggestionFlutter,
    context.l10n.suggestionStudyPlan,
    context.l10n.suggestionTechNews,
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF8E6BFF), Color(0xFF5B3DD8)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF9F7BFF).withValues(alpha: 0.35),
                    blurRadius: 26,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              context.l10n.askAnything,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.chatEmptySubtitle,
              style: const TextStyle(fontSize: 14, color: Colors.white60),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ..._suggestions(context).map(
              (suggestion) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap:
                      () => context.read<ChatCubit>().sendMessage(suggestion),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1840).withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          color: Color(0xFF9F7BFF),
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            suggestion,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingOlderMessagesIndicator extends StatelessWidget {
  const _LoadingOlderMessagesIndicator();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}

class _LoadOlderMessagesError extends StatelessWidget {
  const _LoadOlderMessagesError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Center(
        child: TextButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: Text(context.l10n.loadOlderFailed(message)),
        ),
      ),
    );
  }
}

class _QuickReplies extends StatelessWidget {
  const _QuickReplies();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        if (state is! ChatSuccess || state.isSending) {
          return const SizedBox.shrink();
        }

        final replies = [
          context.l10n.quickSummarize,
          context.l10n.quickExplain,
          context.l10n.quickExamples,
          context.l10n.quickSteps,
        ];

        return SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: replies.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final reply = replies[index];

              return Center(
                child: ActionChip(
                  label: Text(reply),
                  labelStyle: const TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                  backgroundColor: Colors.white.withValues(alpha: 0.06),
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.10)),
                  onPressed: () => context.read<ChatCubit>().sendMessage(reply),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.size, required this.showRobot});

  final double size;
  final bool showRobot;

  @override
  Widget build(BuildContext context) {
    final photoUrl = context.select<AuthCubit, String?>(
      (cubit) => cubit.currentUser?.photoUrl,
    );

    final robot = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8E6BFF), Color(0xFF5B3DD8)],
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9F7BFF).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(
        Icons.smart_toy_rounded,
        color: Colors.white,
        size: size * 0.55,
      ),
    );

    if (photoUrl == null || photoUrl.isEmpty) {
      return showRobot ? robot : const SizedBox.shrink();
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9F7BFF).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.network(
          photoUrl,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => robot,
        ),
      ),
    );
  }
}
