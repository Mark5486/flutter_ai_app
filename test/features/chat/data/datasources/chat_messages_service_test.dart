import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ai_app/features/chat/data/datasources/chat_message_image_service.dart';
import 'package:flutter_ai_app/features/chat/data/datasources/chat_messages_service.dart';
import 'package:flutter_ai_app/features/chat/data/datasources/chat_reply_service.dart';
import 'package:flutter_ai_app/features/chat/data/datasources/chat_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuth extends Mock implements FirebaseAuth {}

class _MockUser extends Mock implements User {}

void main() {
  const userId = 'user-1';
  const chatId = 'chat-1';

  late FakeFirebaseFirestore firestore;
  late ChatStore store;
  late ChatMessagesService service;
  late List<http.Request> requests;
  late String replyText;
  late int replyStatus;

  setUp(() {
    firestore = FakeFirebaseFirestore();
    store = ChatStore(firestore: firestore, userId: () => userId);
    requests = <http.Request>[];
    replyText = 'أهلاً بيك، تحت أمرك.';
    replyStatus = 200;

    final auth = _MockAuth();
    final user = _MockUser();
    when(() => auth.currentUser).thenReturn(user);
    when(() => user.getIdToken()).thenAnswer((_) async => 'id-token');

    final client = MockClient((request) async {
      requests.add(request);
      if (replyStatus != 200) {
        return http.Response('boom', replyStatus);
      }

      return http.Response(
        jsonEncode({'text': replyText}),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });

    service = ChatMessagesService(
      store: store,
      images: ChatMessageImageService(httpClient: client),
      replies: ChatReplyService(store: store, auth: auth, httpClient: client),
    );
  });

  Future<Map<String, dynamic>> messageBySender(String sender) async {
    final snapshot = await store.messages(chatId).get();
    return snapshot.docs
        .firstWhere((doc) => doc.data()[ChatStore.fieldSenderId] == sender)
        .data();
  }

  Future<String?> chatTitle() async {
    final snapshot = await store.userChats.doc(chatId).get();
    return snapshot.data()?[ChatStore.fieldTitle] as String?;
  }

  group('ChatMessagesService.sendMessage', () {
    test(
      'stores the trimmed user message and saves the assistant reply',
      () async {
        await service.sendMessage(chatId, '  ازيك يا صاحبي  ');

        final userMessage = await messageBySender(ChatStore.senderUser);
        expect(userMessage[ChatStore.fieldText], 'ازيك يا صاحبي');
        expect(userMessage[ChatStore.fieldStatus], ChatStore.statusSent);

        final aiMessage = await messageBySender(ChatStore.senderAi);
        expect(aiMessage[ChatStore.fieldText], replyText);
        expect(aiMessage[ChatStore.fieldStatus], ChatStore.statusSent);
        expect(aiMessage[ChatStore.fieldReplyTo], isNotNull);

        final chat = await store.userChats.doc(chatId).get();
        expect(chat.exists, isTrue);
        expect(chat.data()![ChatStore.fieldTitle], 'ازيك يا صاحبي');
      },
    );

    test(
      'sends the conversation and the client message id to the worker',
      () async {
        await service.sendMessage(chatId, 'ازيك');

        expect(requests, hasLength(1));
        expect(requests.single.method, 'POST');
        expect(requests.single.headers['Authorization'], 'Bearer id-token');

        final body = jsonDecode(requests.single.body) as Map<String, dynamic>;
        final sent = body['messages'] as List<dynamic>;
        expect(sent, hasLength(1));
        expect((sent.single as Map<String, dynamic>)['role'], 'user');
        expect((sent.single as Map<String, dynamic>)['text'], 'ازيك');
        expect(body['clientMessageId'], isA<String>());
      },
    );

    test('cuts the chat title down to a preview', () async {
      final long = 'ا' * 40;

      await service.sendMessage(chatId, long);

      final title = await chatTitle();
      expect(title, hasLength(28));
      expect(title!.endsWith('...'), isTrue);
      expect(title.startsWith('ا' * 25), isTrue);
    });

    test(
      'marks the user message as failed when the worker answers with an error',
      () async {
        replyStatus = 500;

        await expectLater(
          service.sendMessage(chatId, 'ازيك'),
          throwsA(anything),
        );

        final userMessage = await messageBySender(ChatStore.senderUser);
        expect(userMessage[ChatStore.fieldStatus], ChatStore.statusFailed);
      },
    );

    test('refuses a blank chat id', () async {
      await expectLater(
        service.sendMessage('   ', 'ازيك'),
        throwsA(isA<ArgumentError>()),
      );
      expect(requests, isEmpty);
    });

    test(
      'refuses empty text when there is no attachment and no audio',
      () async {
        await expectLater(
          service.sendMessage(chatId, '   '),
          throwsA(isA<ArgumentError>()),
        );
        expect(requests, isEmpty);
      },
    );

    test('refuses text longer than the message limit', () async {
      await expectLater(
        service.sendMessage(chatId, 'ا' * 6001),
        throwsA(isA<ArgumentError>()),
      );
      expect(requests, isEmpty);
    });
  });

  group('ChatMessagesService.editMessage', () {
    test('refuses to edit a message the user did not write', () async {
      final aiDoc = await store.messages(chatId).add({
        ChatStore.fieldText: 'رد المساعد',
        ChatStore.fieldSenderId: ChatStore.senderAi,
        ChatStore.fieldStatus: ChatStore.statusSent,
        ChatStore.fieldTimestamp: Timestamp.fromDate(DateTime(2026, 1, 1, 9)),
      });

      await expectLater(
        service.editMessage(chatId, aiDoc.id, 'محاولة تعديل'),
        throwsA(isA<StateError>()),
      );

      final after = await aiDoc.get();
      expect(after.data()![ChatStore.fieldText], 'رد المساعد');
    });

    test('reports a message that no longer exists', () async {
      await expectLater(
        service.editMessage(chatId, 'missing', 'نص'),
        throwsA(isA<StateError>()),
      );
    });
  });

  group('ChatMessagesService.retryMessage', () {
    test(
      'flips a failed message to sent when a reply already exists',
      () async {
        final userDoc = await store.messages(chatId).add({
          ChatStore.fieldText: 'ازيك',
          ChatStore.fieldSenderId: ChatStore.senderUser,
          ChatStore.fieldStatus: ChatStore.statusFailed,
          ChatStore.fieldTimestamp: Timestamp.fromDate(DateTime(2026, 1, 1, 9)),
        });
        await store.messages(chatId).add({
          ChatStore.fieldText: 'رد قديم',
          ChatStore.fieldSenderId: ChatStore.senderAi,
          ChatStore.fieldStatus: ChatStore.statusSent,
          ChatStore.fieldReplyTo: userDoc.id,
          ChatStore.fieldTimestamp: Timestamp.fromDate(
            DateTime(2026, 1, 1, 10),
          ),
        });

        await service.retryMessage(chatId, userDoc.id);

        final after = await userDoc.get();
        expect(after.data()![ChatStore.fieldStatus], ChatStore.statusSent);
        expect(requests, isEmpty);
      },
    );

    test('does nothing for a message that was never failed', () async {
      final userDoc = await store.messages(chatId).add({
        ChatStore.fieldText: 'ازيك',
        ChatStore.fieldSenderId: ChatStore.senderUser,
        ChatStore.fieldStatus: ChatStore.statusSent,
        ChatStore.fieldTimestamp: Timestamp.fromDate(DateTime(2026, 1, 1, 9)),
      });

      await service.retryMessage(chatId, userDoc.id);

      expect(requests, isEmpty);
      final after = await userDoc.get();
      expect(after.data()![ChatStore.fieldStatus], ChatStore.statusSent);
    });
  });

  group('ChatMessagesService.deleteChatSession', () {
    test('removes the chat and every message in it', () async {
      await store.messages(chatId).add({
        ChatStore.fieldText: 'أولى',
        ChatStore.fieldSenderId: ChatStore.senderUser,
        ChatStore.fieldTimestamp: Timestamp.fromDate(DateTime(2026, 1, 1, 9)),
      });
      await store.messages(chatId).add({
        ChatStore.fieldText: 'ثانية',
        ChatStore.fieldSenderId: ChatStore.senderAi,
        ChatStore.fieldTimestamp: Timestamp.fromDate(DateTime(2026, 1, 1, 10)),
      });
      await store.userChats.doc(chatId).set({ChatStore.fieldTitle: 'محادثة'});

      await service.deleteChatSession(chatId);

      expect((await store.messages(chatId).get()).docs, isEmpty);
      expect((await store.userChats.doc(chatId).get()).exists, isFalse);
    });
  });

  group('ChatMessagesService.messagesStream', () {
    test('maps documents to models with the document id', () async {
      await store.messages(chatId).doc('m1').set({
        ChatStore.fieldText: 'أولى',
        ChatStore.fieldSenderId: ChatStore.senderUser,
        ChatStore.fieldStatus: ChatStore.statusSent,
        ChatStore.fieldTimestamp: Timestamp.fromDate(DateTime(2026, 1, 1, 9)),
      });
      await store.messages(chatId).doc('m2').set({
        ChatStore.fieldText: 'ثانية',
        ChatStore.fieldSenderId: ChatStore.senderAi,
        ChatStore.fieldStatus: ChatStore.statusSent,
        ChatStore.fieldTimestamp: Timestamp.fromDate(DateTime(2026, 1, 1, 10)),
      });

      final messages = await service.messagesStream(chatId).first;

      expect(messages, hasLength(2));
      expect(messages.first.id, 'm2');
      expect(messages.first.text, 'ثانية');
      expect(messages.last.id, 'm1');
    });
  });
}
