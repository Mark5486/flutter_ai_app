import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/i_chat_repository.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

class DeleteChatSessionUseCase {
  final IChatRepository repository;

  DeleteChatSessionUseCase(this.repository);

  Future<Either<Failure, void>> call(String chatId) async {
    if (chatId.isEmpty) {
      return Left(ServerFailure(CurrentL10n.strings.invalidChatId));
    }
    return await repository.deleteChatSession(chatId);
  }
}
