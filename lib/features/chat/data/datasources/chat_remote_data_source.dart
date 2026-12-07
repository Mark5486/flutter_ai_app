import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';
import 'package:flutter_ai_app/features/audio/domain/entity/audio_entity.dart';
import 'package:http/http.dart' as http;

import '../../../attachment/domain/entity/attachment_entity.dart';
import '../models/chat_session_model.dart';
import '../models/chat_message_model.dart';
import 'chat_message_image_service.dart';
import 'chat_messages_service.dart';
import 'chat_reply_service.dart';
import 'chat_store.dart';

abstract class IChatRemoteDataSource {
  Stream<List<ChatSessionModel>> getChatSessions();

  Future<String> createNewChat();

  Stream<List<ChatMessageModel>> getMessages(String chatId, {int limit});

  Future<List<ChatMessageModel>> loadOlderMessages(
    String chatId, {
    required DateTime beforeTimestamp,
    required String beforeMessageId,
    int limit,
  });

  Future<void> sendMessage(
    String chatId,
    String text, {
    AttachmentEntity? attachment,
    AudioEntity? audio,
    bool webSearch,
    bool thinking,
  });

  Future<void> retryMessage(String chatId, String messageId);

  Future<void> editMessage(String chatId, String messageId, String newText);

  Future<void> deleteChatSession(String chatId);
}

class ChatRemoteDataSourceImpl implements IChatRemoteDataSource {
  ChatRemoteDataSourceImpl({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
    http.Client? httpClient,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _auth = auth ?? FirebaseAuth.instance,
       _httpClient = httpClient ?? http.Client() {
    _store = ChatStore(firestore: _firestore, userId: () => _userId);
    final images = ChatMessageImageService(httpClient: _httpClient);
    final replies = ChatReplyService(
      store: _store,
      auth: _auth,
      httpClient: _httpClient,
    );
    _messages = ChatMessagesService(
      store: _store,
      images: images,
      replies: replies,
    );
  }

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final http.Client _httpClient;

  late final ChatStore _store;
  late final ChatMessagesService _messages;

  static String get _defaultChatTitle => CurrentL10n.strings.newChat;

  String get _userId {
    final uid = _auth.currentUser?.uid;

    if (uid == null) {
      throw FirebaseAuthException(
        code: 'unauthenticated',
        message: CurrentL10n.strings.chatLoginRequired,
      );
    }

    return uid;
  }

  @override
  Stream<List<ChatSessionModel>> getChatSessions() {
    return _store.userChats
        .orderBy(ChatStore.fieldUpdatedAt, descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map(ChatSessionModel.fromFirestore).toList(),
        );
  }

  @override
  Future<String> createNewChat() async {
    final chatRef = await _store.userChats.add({
      ChatStore.fieldTitle: _defaultChatTitle,
      ChatStore.fieldCreatedAt: FieldValue.serverTimestamp(),
      ChatStore.fieldUpdatedAt: FieldValue.serverTimestamp(),
    });

    return chatRef.id;
  }

  @override
  Stream<List<ChatMessageModel>> getMessages(
    String chatId, {
    int limit = ChatMessagesService.defaultPageSize,
  }) {
    return _messages.messagesStream(chatId, limit: limit);
  }

  @override
  Future<List<ChatMessageModel>> loadOlderMessages(
    String chatId, {
    required DateTime beforeTimestamp,
    required String beforeMessageId,
    int limit = ChatMessagesService.defaultPageSize,
  }) {
    return _messages.olderMessages(
      chatId,
      beforeTimestamp: beforeTimestamp,
      beforeMessageId: beforeMessageId,
      limit: limit,
    );
  }

  @override
  Future<void> sendMessage(
    String chatId,
    String text, {
    AttachmentEntity? attachment,
    AudioEntity? audio,
    bool webSearch = false,
    bool thinking = false,
  }) {
    return _messages.sendMessage(
      chatId,
      text,
      attachment: attachment,
      audio: audio,
      webSearch: webSearch,
      thinking: thinking,
    );
  }

  @override
  Future<void> retryMessage(String chatId, String messageId) {
    return _messages.retryMessage(chatId, messageId);
  }

  @override
  Future<void> editMessage(String chatId, String messageId, String newText) {
    return _messages.editMessage(chatId, messageId, newText);
  }

  @override
  Future<void> deleteChatSession(String chatId) {
    return _messages.deleteChatSession(chatId);
  }
}
