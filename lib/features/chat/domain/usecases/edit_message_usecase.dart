import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/i_chat_repository.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

class EditMessageUseCase {
  final IChatRepository repository;

  EditMessageUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required String chatId,
    required String messageId,
    required String newText,
  }) async {
    if (chatId.isEmpty || messageId.isEmpty) {
      return Left(ServerFailure(CurrentL10n.strings.invalidEditData));
    }

    final text = newText.trim();

    if (text.isEmpty) {
      return Left(ServerFailure(CurrentL10n.strings.cannotSaveEmpty));
    }

    if (text.length > 6000) {
      return Left(ServerFailure(CurrentL10n.strings.messageTooLong(6000)));
    }

    return await repository.editMessage(chatId, messageId, text);
  }
}
