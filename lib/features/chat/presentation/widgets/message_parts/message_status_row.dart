import 'package:flutter/material.dart';

import '../../../domain/entities/chat_message.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';

class MessageStatusRow extends StatelessWidget {
  const MessageStatusRow({
    super.key,
    required this.status,
    required this.isEdited,
    required this.onRetry,
  });

  final MessageStatus status;
  final bool isEdited;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case MessageStatus.sending:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: Colors.white70,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              context.l10n.sending,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        );

      case MessageStatus.failed:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 15),
            const SizedBox(width: 4),
            Text(
              context.l10n.sendFailed,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
            if (onRetry != null) ...[
              const SizedBox(width: 8),
              InkWell(
                onTap: onRetry,
                child: Text(
                  context.l10n.retry,
                  style: const TextStyle(
                    color: Colors.white,
                    decoration: TextDecoration.underline,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ],
        );

      case MessageStatus.sent:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.done_all_rounded,
              color: Color(0xFF00D4A0),
              size: 14,
            ),
            const SizedBox(width: 4),
            Text(
              context.l10n.sent,
              style: const TextStyle(color: Colors.white60, fontSize: 11),
            ),
          ],
        );
    }
  }
}
