import 'package:dartz/dartz.dart';
import 'package:flutter_ai_app/core/errors/failures.dart';
import 'package:flutter_ai_app/features/reports/domain/entities/content_report.dart';
import 'package:flutter_ai_app/features/reports/domain/repositories/i_reports_repository.dart';
import 'package:flutter_ai_app/features/reports/domain/usecases/submit_report_usecase.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeReportsRepository implements IReportsRepository {
  final List<ContentReport> submitted = [];

  Failure? failure;

  @override
  Future<Either<Failure, void>> submitReport(ContentReport report) async {
    submitted.add(report);

    final error = failure;

    if (error != null) {
      return Left(error);
    }

    return const Right(null);
  }
}

void main() {
  late _FakeReportsRepository repository;
  late SubmitReportUseCase useCase;

  setUp(() {
    repository = _FakeReportsRepository();
    useCase = SubmitReportUseCase(repository);
  });

  group('SubmitReportUseCase', () {
    test('trims the reply text and the note before submitting', () async {
      final result = await useCase(
        const ContentReport(
          messageText: '  رد مخالف  ',
          reason: ReportReason.hate,
          note: '  ملاحظة  ',
        ),
      );

      expect(result.isRight(), isTrue);
      expect(repository.submitted, hasLength(1));
      expect(repository.submitted.single.messageText, 'رد مخالف');
      expect(repository.submitted.single.note, 'ملاحظة');
      expect(repository.submitted.single.reason, ReportReason.hate);
    });

    test('rejects a report whose reply text is empty', () async {
      final result = await useCase(
        const ContentReport(messageText: '   ', reason: ReportReason.other),
      );

      expect(
        result,
        const Left<Failure, void>(
          ValidationFailure(ValidationError.cannotReportEmptyReply),
        ),
      );
      expect(repository.submitted, isEmpty);
    });

    test('rejects a note longer than the limit', () async {
      final result = await useCase(
        ContentReport(
          messageText: 'رد مخالف',
          reason: ReportReason.other,
          note: 'ا' * (SubmitReportUseCase.maxNoteLength + 1),
        ),
      );

      expect(
        result,
        const Left<Failure, void>(
          ValidationFailure(
            ValidationError.reportNoteTooLong,
            limit: SubmitReportUseCase.maxNoteLength,
          ),
        ),
      );
      expect(repository.submitted, isEmpty);
    });

    test('clips the stored snapshot to the maximum length', () async {
      final result = await useCase(
        ContentReport(
          messageText: 'ب' * (SubmitReportUseCase.maxMessageTextLength + 5),
          reason: ReportReason.violence,
        ),
      );

      expect(result.isRight(), isTrue);
      expect(
        repository.submitted.single.messageText.length,
        SubmitReportUseCase.maxMessageTextLength,
      );
    });

    test('passes the repository failure through untouched', () async {
      repository.failure = const ServerFailure('السيرفر واقع حاليًا');

      final result = await useCase(
        const ContentReport(messageText: 'رد مخالف', reason: ReportReason.other),
      );

      expect(
        result,
        const Left<Failure, void>(ServerFailure('السيرفر واقع حاليًا')),
      );
    });

    test('every reason code is stable and reads back to its reason', () {
      for (final reason in ReportReason.values) {
        expect(ReportReason.fromCode(reason.code), reason);
      }

      expect(ReportReason.fromCode('unknown'), isNull);
      expect(ReportReason.values, hasLength(6));
    });
  });
}
