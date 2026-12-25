import 'package:equatable/equatable.dart';

class ReportState extends Equatable {
  const ReportState({this.reportedMessageIds = const <String>{}});

  final Set<String> reportedMessageIds;

  ReportState copyWith({Set<String>? reportedMessageIds}) {
    return ReportState(
      reportedMessageIds: reportedMessageIds ?? this.reportedMessageIds,
    );
  }

  @override
  List<Object?> get props => [reportedMessageIds];
}
