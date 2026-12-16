import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/i_chat_repository.dart';

class DeleteChatSessionUseCase {
  final IChatRepository repository;

  DeleteChatSessionUseCase(this.repository);

  Future<Either<Failure, void>> call(String chatId) async {
    if (chatId.isEmpty) {
      return const Left(ValidationFailure(ValidationError.invalidChatId));
    }
    return await repository.deleteChatSession(chatId);
  }
}
