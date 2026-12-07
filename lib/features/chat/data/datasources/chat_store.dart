import 'package:cloud_firestore/cloud_firestore.dart';

class ChatStore {
  ChatStore({required this.firestore, required String Function() userId})
    : _userId = userId;

  final FirebaseFirestore firestore;
  final String Function() _userId;

  static const usersCollection = 'users';
  static const chatsCollection = 'chats';
  static const messagesCollection = 'messages';

  static const fieldTitle = 'title';
  static const fieldCreatedAt = 'createdAt';
  static const fieldUpdatedAt = 'updatedAt';

  static const fieldText = 'text';
  static const fieldSenderId = 'senderId';
  static const fieldTimestamp = 'timestamp';
  static const fieldStatus = 'status';
  static const fieldReplyTo = 'replyTo';
  static const fieldImageUrl = 'imageUrl';
  static const fieldImageMimeType = 'imageMimeType';
  static const fieldAudioUrl = 'audioUrl';
  static const fieldThoughts = 'thoughts';
  static const fieldSources = 'sources';
  static const fieldIsEdited = 'isEdited';
  static const fieldOriginalText = 'originalText';
  static const fieldEditedAt = 'editedAt';

  static const senderUser = 'user';
  static const senderAi = 'ai';

  static const statusSending = 'sending';
  static const statusSent = 'sent';
  static const statusFailed = 'failed';

  CollectionReference<Map<String, dynamic>> get userChats {
    return firestore
        .collection(usersCollection)
        .doc(_userId())
        .collection(chatsCollection);
  }

  CollectionReference<Map<String, dynamic>> messages(String chatId) {
    return userChats.doc(chatId).collection(messagesCollection);
  }
}
