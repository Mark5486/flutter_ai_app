import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/content_report.dart';
import '../repositories/i_reports_repository.dart';

class SubmitReportUseCase {
  static const int maxNoteLength = 500;
  static const int maxMessageTextLength = 20000;

  final IReportsRepository repository;

  SubmitReportUseCase(this.repository);

  Future<Either<Failure, void>> call(ContentReport report) async {
    final messageText = report.messageText.trim();

    if (messageText.isEmpty) {
      return const Left(
        ValidationFailure(ValidationError.cannotReportEmptyReply),
      );
    }

    final note = report.note.trim();

    if (note.length > maxNoteLength) {
      return const Left(
        ValidationFailure(
          ValidationError.reportNoteTooLong,
          limit: maxNoteLength,
        ),
      );
    }

    final snapshot =
        messageText.length > maxMessageTextLength
            ? messageText.substring(0, maxMessageTextLength)
            : messageText;

    return await repository.submitReport(
      ContentReport(
        messageText: snapshot,
        reason: report.reason,
        note: note,
      ),
    );
  }
}
