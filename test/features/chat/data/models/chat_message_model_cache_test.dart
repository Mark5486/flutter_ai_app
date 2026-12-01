import 'dart:convert';

import 'package:flutter_ai_app/features/chat/data/models/chat_message_model.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/chat_message.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/message_source.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatMessageModel offline cache format', () {
    final original = ChatMessageModel(
      id: 'msg-1',
      text: 'أهلاً',
      sender: MessageSender.user,
      status: MessageStatus.sent,
      timestamp: DateTime.utc(2026, 11, 28, 1, 30),
      thoughts: 'thinking',
      sources: const [
        MessageSource(title: 'Flutter', url: 'https://flutter.dev'),
      ],
      isEdited: true,
      originalText: 'أهلا',
      editedAt: DateTime.utc(2026, 11, 28, 1, 35),
    );

    test('survives a JSON round trip', () {
      final encoded = jsonEncode(original.toCacheMap());
      final decoded = ChatMessageModel.fromCacheMap(
        jsonDecode(encoded) as Map<String, dynamic>,
      );

      expect(decoded.id, original.id);
      expect(decoded.text, original.text);
      expect(decoded.sender, MessageSender.user);
      expect(decoded.status, MessageStatus.sent);
      expect(decoded.timestamp, original.timestamp);
      expect(decoded.thoughts, 'thinking');
      expect(decoded.sources.single.url, 'https://flutter.dev');
      expect(decoded.isEdited, isTrue);
      expect(decoded.originalText, 'أهلا');
      expect(decoded.editedAt, original.editedAt);
    });

    test('keeps an AI message without optional fields', () {
      final ai = ChatMessageModel(
        id: 'msg-2',
        text: 'رد',
        sender: MessageSender.ai,
        timestamp: DateTime.utc(2026, 11, 28, 2),
      );

      final decoded = ChatMessageModel.fromCacheMap(
        jsonDecode(jsonEncode(ai.toCacheMap())) as Map<String, dynamic>,
      );

      expect(decoded.sender, MessageSender.ai);
      expect(decoded.sources, isEmpty);
      expect(decoded.thoughts, isNull);
      expect(decoded.isEdited, isFalse);
    });

    test('a broken payload does not throw', () {
      final decoded = ChatMessageModel.fromCacheMap(const {'id': 'x'});

      expect(decoded.text, isEmpty);
      expect(decoded.status, MessageStatus.sent);
    });
  });
}
