import 'package:flutter_ai_app/core/l10n/failure_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/content_report.dart';
import '../../domain/usecases/submit_report_usecase.dart';
import 'report_state.dart';

class ReportCubit extends Cubit<ReportState> {
  ReportCubit(this._submitReportUseCase) : super(const ReportState());

  final SubmitReportUseCase _submitReportUseCase;

  bool isReported(String messageId) =>
      state.reportedMessageIds.contains(messageId);

  Future<String?> submitReport({
    required String messageId,
    required String messageText,
    required ReportReason reason,
    String note = '',
  }) async {
    if (isReported(messageId)) {
      return null;
    }

    final result = await _submitReportUseCase(
      ContentReport(messageText: messageText, reason: reason, note: note),
    );

    if (isClosed) {
      return null;
    }

    return result.fold(
      (failure) => failure.message,
      (_) {
        emit(
          state.copyWith(
            reportedMessageIds: {...state.reportedMessageIds, messageId},
          ),
        );
        return null;
      },
    );
  }
}
