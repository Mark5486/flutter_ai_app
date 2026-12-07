import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

import '../../../attachment/domain/entity/attachment_entity.dart';
import '../../../audio/domain/entity/audio_entity.dart';
import '../models/chat_message_model.dart';
import 'chat_message_image_service.dart';
import 'chat_reply_service.dart';
import 'chat_store.dart';

class ChatMessagesService {
  ChatMessagesService({
    required this.store,
    required ChatMessageImageService images,
    required ChatReplyService replies,
  }) : _images = images,
       _replies = replies;

  final ChatStore store;
  final ChatMessageImageService _images;
  final ChatReplyService _replies;

  static const defaultPageSize = 30;
  static const _titlePreviewLength = 25;
  static const _maxMessageLength = 6000;

  static String get _imageOnlyTitlePreview => CurrentL10n.strings.photoTitle;
  static String get _audioOnlyTitlePreview => CurrentL10n.strings.voiceMessage;

  Stream<List<ChatMessageModel>> messagesStream(
    String chatId, {
    int limit = defaultPageSize,
  }) {
    validateChatId(chatId);

    return store
        .messages(chatId)
        .orderBy(ChatStore.fieldTimestamp, descending: true)
        .orderBy(FieldPath.documentId, descending: true)
        .limit(limit)
        .snapshots()
        .map(_mapSnapshot);
  }

  Future<List<ChatMessageModel>> olderMessages(
    String chatId, {
    required DateTime beforeTimestamp,
    required String beforeMessageId,
    int limit = defaultPageSize,
  }) async {
    validateChatId(chatId);

    final snapshot =
        await store
            .messages(chatId)
            .orderBy(ChatStore.fieldTimestamp, descending: true)
            .orderBy(FieldPath.documentId, descending: true)
            .startAfter([Timestamp.fromDate(beforeTimestamp), beforeMessageId])
            .limit(limit)
            .get();

    return _mapSnapshot(snapshot);
  }

  Future<void> sendMessage(
    String chatId,
    String text, {
    AttachmentEntity? attachment,
    AudioEntity? audio,
    bool webSearch = false,
    bool thinking = false,
  }) async {
    validateChatId(chatId);

    final messageText = text.trim();
    validateMessage(
      messageText,
      allowEmpty: attachment != null || audio != null,
    );
    final chatRef = store.userChats.doc(chatId);
    final messagesRef = chatRef.collection(ChatStore.messagesCollection);
    final userMessageRef = messagesRef.doc();

    String? imageUrl;
    String? audioUrl;
    PreparedChatImage? preparedImage;

    if (attachment != null) {
      preparedImage = await _images.prepare(attachment.bytes);
      imageUrl = preparedImage.dataUrl;
    }
    if (audio != null) {
      audioUrl = audio.url;
    }

    final batch = store.firestore.batch();
    batch.set(userMessageRef, {
      ChatStore.fieldText: messageText,
      ChatStore.fieldSenderId: ChatStore.senderUser,
      ChatStore.fieldStatus: ChatStore.statusSending,
      ChatStore.fieldTimestamp: FieldValue.serverTimestamp(),
      if (imageUrl != null) ChatStore.fieldImageUrl: imageUrl,
      if (attachment != null)
        ChatStore.fieldImageMimeType: ChatMessageImageService.compressedMime,
      if (audioUrl != null) ChatStore.fieldAudioUrl: audioUrl,
    });

    final preview =
        messageText.isNotEmpty
            ? messageText
            : attachment != null
            ? _imageOnlyTitlePreview
            : _audioOnlyTitlePreview;
    final title =
        preview.length > _titlePreviewLength
            ? '${preview.substring(0, _titlePreviewLength)}...'
            : preview;
    batch.set(chatRef, {
      ChatStore.fieldTitle: title,
      ChatStore.fieldUpdatedAt: FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    await batch.commit();

    await _replies.generateAndSaveReply(
      chatId: chatId,
      userMessageRef: userMessageRef,
      imageBytes: preparedImage?.bytes,
      imageMimeType:
          preparedImage != null ? ChatMessageImageService.compressedMime : null,
      webSearch: webSearch,
      thinking: thinking,
    );
  }

  Future<void> editMessage(
    String chatId,
    String messageId,
    String newText,
  ) async {
    validateChatId(chatId);

    final messageText = newText.trim();
    validateMessage(messageText);

    final messageRef = store.messages(chatId).doc(messageId);
    final messageSnapshot = await messageRef.get();

    if (!messageSnapshot.exists) {
      throw StateError(CurrentL10n.strings.messageNotFound);
    }

    final data = messageSnapshot.data()!;

    if (data[ChatStore.fieldSenderId] != ChatStore.senderUser) {
      throw StateError(CurrentL10n.strings.editOwnOnly);
    }

    final editedTimestamp = data[ChatStore.fieldTimestamp] as Timestamp?;
    final hasImage = data[ChatStore.fieldImageUrl] != null;
    final imageMimeType = data[ChatStore.fieldImageMimeType] as String?;

    final previousOriginal = data[ChatStore.fieldOriginalText] as String?;
    final textBeforeEdit = data[ChatStore.fieldText] as String? ?? '';

    final batch = store.firestore.batch();

    batch.update(messageRef, {
      ChatStore.fieldText: messageText,
      ChatStore.fieldIsEdited: true,
      ChatStore.fieldOriginalText:
          (previousOriginal != null && previousOriginal.trim().isNotEmpty)
              ? previousOriginal
              : textBeforeEdit,
      ChatStore.fieldEditedAt: FieldValue.serverTimestamp(),
      ChatStore.fieldStatus: ChatStore.statusSending,
    });

    batch.set(store.userChats.doc(chatId), {
      ChatStore.fieldUpdatedAt: FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    if (editedTimestamp != null) {
      final newerMessages =
          await store
              .messages(chatId)
              .where(ChatStore.fieldTimestamp, isGreaterThan: editedTimestamp)
              .get();

      for (final message in newerMessages.docs) {
        batch.delete(message.reference);
      }
    }

    await batch.commit();

    final imageBytes =
        hasImage
            ? await _images.loadBytes(data[ChatStore.fieldImageUrl] as String)
            : null;

    await _replies.generateAndSaveReply(
      chatId: chatId,
      userMessageRef: messageRef,
      imageBytes: imageBytes,
      imageMimeType:
          imageBytes != null
              ? (imageMimeType ?? ChatMessageImageService.compressedMime)
              : null,
    );
  }

  Future<void> retryMessage(String chatId, String messageId) async {
    validateChatId(chatId);

    final userMessageRef = store.messages(chatId).doc(messageId);
    final userMessageSnapshot = await userMessageRef.get();

    if (!userMessageSnapshot.exists) {
      throw StateError(CurrentL10n.strings.messageNotFound);
    }

    final data = userMessageSnapshot.data()!;

    if (data[ChatStore.fieldSenderId] != ChatStore.senderUser) {
      throw StateError(CurrentL10n.strings.retryUserOnly);
    }

    if (data[ChatStore.fieldStatus] != ChatStore.statusFailed) {
      return;
    }

    final existingReply =
        await store
            .messages(chatId)
            .where(ChatStore.fieldReplyTo, isEqualTo: messageId)
            .limit(1)
            .get();

    if (existingReply.docs.isNotEmpty) {
      await userMessageRef.update({
        ChatStore.fieldStatus: ChatStore.statusSent,
      });
      return;
    }

    await userMessageRef.update({
      ChatStore.fieldStatus: ChatStore.statusSending,
    });

    final imageUrl = data[ChatStore.fieldImageUrl] as String?;
    final imageMimeType = data[ChatStore.fieldImageMimeType] as String?;

    final imageBytes =
        imageUrl != null ? await _images.loadBytes(imageUrl) : null;

    await _replies.generateAndSaveReply(
      chatId: chatId,
      userMessageRef: userMessageRef,
      imageBytes: imageBytes,
      imageMimeType:
          imageBytes != null
              ? (imageMimeType ?? ChatMessageImageService.compressedMime)
              : null,
    );
  }

  Future<void> deleteChatSession(String chatId) async {
    validateChatId(chatId);

    final chatRef = store.userChats.doc(chatId);
    final messages =
        await chatRef.collection(ChatStore.messagesCollection).get();

    for (var start = 0; start < messages.docs.length; start += 500) {
      final batch = store.firestore.batch();
      final end =
          start + 500 > messages.docs.length
              ? messages.docs.length
              : start + 500;

      for (final message in messages.docs.sublist(start, end)) {
        batch.delete(message.reference);
      }

      await batch.commit();
    }

    await chatRef.delete();
  }

  List<ChatMessageModel> _mapSnapshot(
    QuerySnapshot<Map<String, dynamic>> snapshot,
  ) {
    return snapshot.docs
        .map((doc) => ChatMessageModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  void validateChatId(String chatId) {
    if (chatId.trim().isEmpty) {
      throw ArgumentError.value(
        chatId,
        'chatId',
        CurrentL10n.strings.invalidChatId,
      );
    }
  }

  void validateMessage(String text, {bool allowEmpty = false}) {
    if (!allowEmpty && text.isEmpty) {
      throw ArgumentError.value(
        text,
        'text',
        CurrentL10n.strings.cannotSendEmpty,
      );
    }

    if (text.length > _maxMessageLength) {
      throw ArgumentError.value(
        text,
        'text',
        CurrentL10n.strings.messageTooLong(_maxMessageLength),
      );
    }
  }
}
