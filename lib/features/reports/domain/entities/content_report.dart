import 'package:equatable/equatable.dart';

enum ReportReason {
  harassment('harassment'),
  hate('hate'),
  sexual('sexual'),
  violence('violence'),
  selfHarm('self_harm'),
  other('other');

  const ReportReason(this.code);

  final String code;

  static ReportReason? fromCode(String code) {
    for (final reason in ReportReason.values) {
      if (reason.code == code) {
        return reason;
      }
    }

    return null;
  }
}

class ContentReport extends Equatable {
  const ContentReport({
    required this.messageText,
    required this.reason,
    this.note = '',
  });

  final String messageText;

  final ReportReason reason;

  final String note;

  @override
  List<Object?> get props => [messageText, reason, note];
}
