part of '../chat_view.dart';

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
          padding: const EdgeInsets.fromLTRB(
            AppSizes.paddingSmall,
            AppSizes.gap6,
            AppSizes.paddingSmall,
            AppSizes.gap6,
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.menu_rounded),
                tooltip: context.l10n.previousChats,
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
              if (!compact) ...[
                const SizedBox(width: AppSizes.paddingExtraSmall),
                const _ProfileAvatarButton(size: 42),
              ] else ...[
                const _ProfileAvatarButton(size: 32),
              ],
              const SizedBox(width: AppSizes.gap12),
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
                        const SizedBox(width: AppSizes.paddingExtraSmall),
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
                  icon: const Icon(
                    Icons.ios_share_rounded,
                    size: AppSizes.icon20,
                  ),
                  tooltip: context.l10n.exportChat,
                  onPressed: exportAction,
                ),
                IconButton(
                  icon: const Icon(Icons.search_rounded, size: AppSizes.icon20),
                  tooltip: context.l10n.searchChat,
                  onPressed: searchAction,
                ),
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(AppSizes.gap6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.settings_outlined,
                      size: AppSizes.iconSmall,
                    ),
                  ),
                  tooltip: context.l10n.settings,
                  onPressed: openSettings,
                ),
              ],
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(AppSizes.gap6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add_comment_outlined,
                    size: AppSizes.iconSmall,
                  ),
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
