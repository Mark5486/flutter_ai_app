import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/local_storage_keys.dart';
import '../../domain/entities/chat_message.dart';
import '../models/chat_message_model.dart';

abstract interface class IChatLocalDataSource {
  Future<List<ChatMessage>> readMessages(String chatId);

  Future<void> writeMessages(String chatId, List<ChatMessage> messages);

  Future<void> clear(String chatId);
}

class ChatLocalDataSourceImpl implements IChatLocalDataSource {
  const ChatLocalDataSourceImpl(this._preferences);

  static const int _maxCachedMessages = 60;

  final SharedPreferences _preferences;

  String _key(String chatId) =>
      '${LocalStorageKeys.cachedMessagesPrefix}$chatId';

  @override
  Future<List<ChatMessage>> readMessages(String chatId) async {
    final raw = _preferences.getString(_key(chatId));
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;

      return decoded
          .map(
            (item) =>
                ChatMessageModel.fromCacheMap(item as Map<String, dynamic>),
          )
          .toList();
    } catch (_) {
      await _preferences.remove(_key(chatId));
      return const [];
    }
  }

  @override
  Future<void> writeMessages(String chatId, List<ChatMessage> messages) async {
    final trimmed =
        messages.length > _maxCachedMessages
            ? messages.sublist(0, _maxCachedMessages)
            : messages;

    final encoded = jsonEncode(
      trimmed
          .map(ChatMessageModel.fromEntity)
          .map((m) => m.toCacheMap())
          .toList(),
    );

    await _preferences.setString(_key(chatId), encoded);
  }

  @override
  Future<void> clear(String chatId) async {
    await _preferences.remove(_key(chatId));
  }
}
