import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/di/core_locator.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_ai_app/core/widgets/loading_view.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/chat_message.dart';
import 'package:flutter_ai_app/features/chat/domain/usecases/get_messages_usecase.dart';

class ChatSearchPage extends StatefulWidget {
  const ChatSearchPage({super.key, required this.chatId});

  final String chatId;

  @override
  State<ChatSearchPage> createState() => _ChatSearchPageState();
}

class _ChatSearchPageState extends State<ChatSearchPage> {
  final _controller = TextEditingController();

  List<ChatMessage> _messages = const [];
  bool _loading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final result =
        await getIt<GetMessagesUseCase>()(widget.chatId, limit: 60).first;

    if (!mounted) {
      return;
    }

    setState(() {
      _messages = result.fold((_) => const <ChatMessage>[], (list) => list);
      _loading = false;
    });
  }

  List<ChatMessage> get _results {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) {
      return const [];
    }

    return _messages
        .where((message) => message.text.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: context.l10n.searchHint,
            border: InputBorder.none,
          ),
        ),
      ),
      body: _buildBody(results),
    );
  }

  Widget _buildBody(List<ChatMessage> results) {
    if (_loading) {
      return const LoadingView();
    }

    if (_query.trim().isEmpty) {
      return _CenteredNote(text: context.l10n.searchPrompt);
    }

    if (results.isEmpty) {
      return _CenteredNote(text: context.l10n.searchEmpty);
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.paddingMedium,
        AppSizes.gap12,
        AppSizes.paddingMedium,
        AppSizes.paddingLarge,
      ),
      itemCount: results.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final message = results[index];

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: AppSizes.gap6),
          leading: Icon(
            message.sender == MessageSender.user
                ? Icons.person_outline_rounded
                : Icons.smart_toy_outlined,
            size: AppSizes.icon20,
          ),
          title: Text(
            message.text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        );
      },
    );
  }
}

class _CenteredNote extends StatelessWidget {
  const _CenteredNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingExtraLarge),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ),
    );
  }
}
