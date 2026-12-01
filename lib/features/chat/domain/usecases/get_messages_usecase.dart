import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/chat_message.dart';
import '../repositories/i_chat_repository.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

class GetMessagesUseCase {
  final IChatRepository repository;

  GetMessagesUseCase(this.repository);

  Stream<Either<Failure, List<ChatMessage>>> call(
    String chatId, {
    int limit = 30,
  }) {
    if (chatId.isEmpty) {
      return Stream.value(
        Left(ServerFailure(CurrentL10n.strings.invalidChatId)),
      );
    }

    return repository.getMessages(chatId, limit: limit);
  }
}
