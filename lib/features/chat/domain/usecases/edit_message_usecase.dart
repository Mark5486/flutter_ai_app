import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/i_chat_repository.dart';

class EditMessageUseCase {
  static const int maxMessageLength = 6000;

  final IChatRepository repository;

  EditMessageUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required String chatId,
    required String messageId,
    required String newText,
  }) async {
    if (chatId.isEmpty || messageId.isEmpty) {
      return const Left(ValidationFailure(ValidationError.invalidEditData));
    }

    final text = newText.trim();

    if (text.isEmpty) {
      return const Left(ValidationFailure(ValidationError.cannotSaveEmpty));
    }

    if (text.length > maxMessageLength) {
      return const Left(
        ValidationFailure(
          ValidationError.messageTooLong,
          limit: maxMessageLength,
        ),
      );
    }

    return await repository.editMessage(chatId, messageId, text);
  }
}
