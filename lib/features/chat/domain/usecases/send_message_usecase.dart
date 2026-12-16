import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../attachment/domain/entity/attachment_entity.dart';
import '../../../audio/domain/entity/audio_entity.dart';
import '../repositories/i_chat_repository.dart';

class SendMessageUseCase {
  final IChatRepository repository;

  SendMessageUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required String chatId,
    required String text,
    AttachmentEntity? attachment,
    AudioEntity? audio,
    bool webSearch = false,
    bool thinking = false,
  }) async {
    if (chatId.isEmpty) {
      return const Left(ValidationFailure(ValidationError.invalidChatId));
    }

    if (text.trim().isEmpty && attachment == null && audio == null) {
      return const Left(ValidationFailure(ValidationError.cannotSendEmpty));
    }

    return await repository.sendMessage(
      chatId,
      text.trim(),
      attachment: attachment,
      audio: audio,
      webSearch: webSearch,
      thinking: thinking,
    );
  }
}
