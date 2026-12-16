import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';
import 'package:flutter_ai_app/features/chat/domain/entities/message_source.dart';
import 'package:http/http.dart' as http;

import 'chat_store.dart';

class AiReply {
  const AiReply({required this.text, this.thoughts, this.sources = const []});

  final String text;
  final String? thoughts;
  final List<MessageSource> sources;
}

class ChatReplyService {
  ChatReplyService({
    required this.store,
    required FirebaseAuth auth,
    required http.Client httpClient,
  }) : _auth = auth,
       _httpClient = httpClient;

  final ChatStore store;
  final FirebaseAuth _auth;
  final http.Client _httpClient;

  static const String _backendUrl = String.fromEnvironment(
    'CHAT_WORKER_URL',
    defaultValue: 'https://flutter-ai-backend.markrafik633.workers.dev',
  );

  static String get _resolvedBackendUrl {
    if (_backendUrl.trim().isEmpty) {
      throw StateError(
        'CHAT_WORKER_URL is empty. Pass '
        '--dart-define=CHAT_WORKER_URL=https://<worker-url> when building.',
      );
    }

    return _backendUrl.trim();
  }

  static const _contextMessagesLimit = 20;

  Future<void> generateAndSaveReply({
    required String chatId,
    required DocumentReference<Map<String, dynamic>> userMessageRef,
    Uint8List? imageBytes,
    String? imageMimeType,
    bool webSearch = false,
    bool thinking = false,
  }) async {
    try {
      final history = await _loadConversationContext(chatId);

      final reply = await _generateAiResponse(
        history: history,
        clientMessageId: userMessageRef.id,
        imageBytes: imageBytes,
        imageMimeType: imageMimeType,
        webSearch: webSearch,
        thinking: thinking,
      );

      final aiMessageRef = store.messages(chatId).doc();
      final batch = store.firestore.batch();

      batch.set(aiMessageRef, {
        ChatStore.fieldText: reply.text,
        ChatStore.fieldSenderId: ChatStore.senderAi,
        ChatStore.fieldStatus: ChatStore.statusSent,
        ChatStore.fieldReplyTo: userMessageRef.id,
        ChatStore.fieldTimestamp: FieldValue.serverTimestamp(),
        if (reply.thoughts != null) ChatStore.fieldThoughts: reply.thoughts,
        if (reply.sources.isNotEmpty)
          ChatStore.fieldSources:
              reply.sources.map((source) => source.toMap()).toList(),
      });

      batch.update(userMessageRef, {
        ChatStore.fieldStatus: ChatStore.statusSent,
      });

      await batch.commit();
    } catch (_) {
      await userMessageRef.update({
        ChatStore.fieldStatus: ChatStore.statusFailed,
      });
      rethrow;
    }
  }

  Future<List<Map<String, String>>> _loadConversationContext(
    String chatId,
  ) async {
    final snapshot =
        await store
            .messages(chatId)
            .orderBy(ChatStore.fieldTimestamp, descending: true)
            .limit(_contextMessagesLimit)
            .get();

    return snapshot.docs.reversed
        .map((doc) => doc.data())
        .where(
          (data) =>
              data[ChatStore.fieldStatus] != ChatStore.statusFailed &&
              ((data[ChatStore.fieldText] as String? ?? '').trim().isNotEmpty ||
                  data[ChatStore.fieldImageUrl] != null ||
                  data[ChatStore.fieldAudioUrl] != null),
        )
        .map((data) {
          final text = (data[ChatStore.fieldText] as String? ?? '').trim();
          final hasImage = data[ChatStore.fieldImageUrl] != null;
          final hasAudio = data[ChatStore.fieldAudioUrl] != null;
          return {
            'role':
                data[ChatStore.fieldSenderId] == ChatStore.senderUser
                    ? 'user'
                    : 'model',
            'text':
                text.isNotEmpty
                    ? text
                    : hasImage
                    ? 'أرسل صورة.'
                    : hasAudio
                    ? 'أرسل رسالة صوتية غير مفرغة.'
                    : '',
          };
        })
        .toList();
  }

  Future<AiReply> _generateAiResponse({
    required List<Map<String, String>> history,
    required String clientMessageId,
    Uint8List? imageBytes,
    String? imageMimeType,
    bool webSearch = false,
    bool thinking = false,
  }) async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) {
      throw FirebaseAuthException(
        code: 'unauthenticated',
        message: CurrentL10n.strings.sessionExpired,
      );
    }
    final idToken = await currentUser.getIdToken();
    if (idToken == null || idToken.isEmpty) {
      throw StateError(CurrentL10n.strings.sessionVerifyFailed);
    }

    final response = await _httpClient
        .post(
          Uri.parse(_resolvedBackendUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $idToken',
          },
          body: jsonEncode({
            'messages': history,
            'clientMessageId': clientMessageId,
            if (webSearch) 'webSearch': true,
            if (thinking) 'thinking': true,
            if (imageBytes != null && imageMimeType != null)
              'image': {
                'mimeType': imageMimeType,
                'data': base64Encode(imageBytes),
              },
          }),
        )
        .timeout(const Duration(seconds: 40));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        CurrentL10n.strings.assistantReplyFailed(response.statusCode),
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! Map<String, dynamic>) {
      throw FormatException(CurrentL10n.strings.serverResponseInvalid);
    }

    final text = decoded['text'];

    if (text is! String || text.trim().isEmpty) {
      throw FormatException(CurrentL10n.strings.aiResponseEmpty);
    }

    return AiReply(
      text: text.trim(),
      thoughts: _parseThoughts(decoded['thoughts']),
      sources: _parseSources(decoded['sources']),
    );
  }

  String? _parseThoughts(dynamic value) {
    if (value is! String || value.trim().isEmpty) {
      return null;
    }
    return value.trim();
  }

  List<MessageSource> _parseSources(dynamic value) {
    if (value is! List) {
      return const [];
    }

    final sources = <MessageSource>[];

    for (final item in value) {
      if (item is Map<String, dynamic> &&
          item['title'] is String &&
          item['url'] is String &&
          (item['title'] as String).trim().isNotEmpty &&
          (item['url'] as String).trim().isNotEmpty) {
        sources.add(
          MessageSource(
            title: item['title'] as String,
            url: item['url'] as String,
          ),
        );
      }
    }

    return sources;
  }
}
