import 'package:flutter_ai_app/features/reports/domain/entities/content_report.dart';
import 'package:flutter_ai_app/features/reports/domain/repositories/i_reports_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockReportsRepository extends Mock implements IReportsRepository {}

void registerReportsTestFallbacks() {
  registerFallbackValue(
    const ContentReport(
      messageText: 'محتوى تجريبي',
      reason: ReportReason.other,
    ),
  );
}
