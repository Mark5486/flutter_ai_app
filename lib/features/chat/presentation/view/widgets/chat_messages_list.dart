part of '../chat_view.dart';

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
          return const LoadingView();
        }

        if (state is ChatError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingLarge),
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
        padding: const EdgeInsets.all(AppSizes.paddingLarge),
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
            const SizedBox(height: AppSizes.gap20),
            Text(
              context.l10n.askAnything,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: AppSizes.paddingSmall),
            Text(
              context.l10n.chatEmptySubtitle,
              style: const TextStyle(fontSize: 14, color: Colors.white60),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.gap28),
            ..._suggestions(context).map(
              (suggestion) => Padding(
                padding: const EdgeInsets.only(bottom: AppSizes.gap10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppSizes.radius14),
                  onTap:
                      () => context.read<ChatCubit>().sendMessage(suggestion),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1840).withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(AppSizes.radius14),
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
                          size: AppSizes.iconSmall,
                        ),
                        const SizedBox(width: AppSizes.paddingSmall),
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
      padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMedium),
      child: Center(
        child: SizedBox(
          height: AppSizes.paddingLarge,
          width: AppSizes.paddingLarge,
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
      padding: const EdgeInsets.all(AppSizes.gap12),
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
          height: AppSizes.gap44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.gap12),
            itemCount: replies.length,
            separatorBuilder:
                (_, _) => const SizedBox(width: AppSizes.paddingSmall),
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
