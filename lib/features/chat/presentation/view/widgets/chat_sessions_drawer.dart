part of '../chat_view.dart';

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
                    return const LoadingView();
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
