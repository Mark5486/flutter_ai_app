import 'dart:io';

import 'package:flutter_ai_app/features/chat/domain/entities/chat_message.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

Future<bool> exportConversationAsHtml({
  required List<ChatMessage> messages,
  required String title,
}) async {
  if (messages.isEmpty) {
    return false;
  }

  final directory = await getTemporaryDirectory();
  final file = File(
    '${directory.path}/chat-${DateTime.now().millisecondsSinceEpoch}.html',
  );

  await file.writeAsString(_buildHtml(messages, title), flush: true);

  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: 'text/html')],
      subject: title,
    ),
  );

  return true;
}

String _buildHtml(List<ChatMessage> messages, String title) {
  final buffer =
      StringBuffer()
        ..writeln('<!doctype html>')
        ..writeln(
          '<html lang="${CurrentL10n.locale.languageCode}" dir="${CurrentL10n.locale.languageCode == 'ar' ? 'rtl' : 'ltr'}">',
        )
        ..writeln('<head>')
        ..writeln('<meta charset="utf-8">')
        ..writeln(
          '<meta name="viewport" content="width=device-width, initial-scale=1">',
        )
        ..writeln('<title>${_escape(title)}</title>')
        ..writeln('<style>')
        ..writeln('''
  :root { color-scheme: light; }
  body {
    font-family: "Segoe UI", "Noto Naskh Arabic", "Tahoma", sans-serif;
    background: #f7f5ff; color: #1b1730;
    margin: 0; padding: 32px 20px; line-height: 1.7;
  }
  .page { max-width: 760px; margin: 0 auto; }
  h1 { font-size: 20px; margin: 0 0 4px; }
  .meta { color: #6b6480; font-size: 13px; margin-bottom: 28px; }
  .msg { margin: 0 0 16px; padding: 12px 16px; border-radius: 14px; }
  .user { background: #6d4df0; color: #fff; }
  .ai { background: #fff; border: 1px solid #e6e1f7; }
  .who { font-size: 12px; opacity: .7; margin-bottom: 4px; }
  .text { white-space: pre-wrap; word-wrap: break-word; }
  .time { font-size: 11px; opacity: .6; margin-top: 6px; }
  @media print { body { background: #fff; } .msg { break-inside: avoid; } }
''')
        ..writeln('</style>')
        ..writeln('</head>')
        ..writeln('<body><div class="page">')
        ..writeln('<h1>${_escape(title)}</h1>')
        ..writeln(
          '<div class="meta">${CurrentL10n.strings.exportMessageCount(messages.length)}</div>',
        );

  for (final message in messages) {
    final isUser = message.sender == MessageSender.user;
    final who =
        isUser
            ? CurrentL10n.strings.exportYou
            : CurrentL10n.strings.exportAssistant;
    final time =
        '${message.timestamp.hour.toString().padLeft(2, '0')}:'
        '${message.timestamp.minute.toString().padLeft(2, '0')}';

    final cssClass = isUser ? 'user' : 'ai';

    buffer
      ..writeln('<div class="msg $cssClass">')
      ..writeln('<div class="who">$who</div>')
      ..writeln('<div class="text">${_escape(message.text)}</div>')
      ..writeln('<div class="time">$time</div>')
      ..writeln('</div>');
  }

  buffer.writeln('</div></body></html>');

  return buffer.toString();
}

String _escape(String value) {
  return value
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');
}
