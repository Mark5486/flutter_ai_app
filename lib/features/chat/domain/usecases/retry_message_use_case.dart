import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/i_chat_repository.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

class RetryMessageUseCase {
  const RetryMessageUseCase(this._repository);

  final IChatRepository _repository;

  Future<Either<Failure, void>> call({
    required String chatId,
    required String messageId,
  }) {
    if (chatId.trim().isEmpty || messageId.trim().isEmpty) {
      return Future.value(
        Left(ServerFailure(CurrentL10n.strings.invalidRetryData)),
      );
    }

    return _repository.retryMessage(chatId, messageId);
  }
}
