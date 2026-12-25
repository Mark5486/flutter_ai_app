import 'package:equatable/equatable.dart';

import 'failure_kind.dart';

abstract class Failure extends Equatable {
  const Failure(this.kind, {this.detail});

  final FailureKind kind;

  final String? detail;

  @override
  List<Object?> get props => [kind, detail];
}

class ServerFailure extends Failure {
  const ServerFailure([String? detail])
    : super(FailureKind.server, detail: detail);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String? detail])
    : super(FailureKind.network, detail: detail);
}

class CacheFailure extends Failure {
  const CacheFailure([String? detail])
    : super(FailureKind.cache, detail: detail);
}

class AuthenticationFailure extends Failure {
  const AuthenticationFailure([String? detail])
    : super(FailureKind.auth, detail: detail);
}

class PermissionFailure extends Failure {
  const PermissionFailure([String? detail])
    : super(FailureKind.permission, detail: detail);
}

class FileFailure extends Failure {
  const FileFailure([String? detail]) : super(FailureKind.file, detail: detail);
}

class AIFailure extends Failure {
  const AIFailure([String? detail]) : super(FailureKind.ai, detail: detail);
}

class UnknownFailure extends Failure {
  const UnknownFailure([String? detail])
    : super(FailureKind.unknown, detail: detail);
}

enum ValidationError {
  invalidChatId,
  invalidEditData,
  cannotSendEmpty,
  cannotSaveEmpty,
  messageTooLong,
  invalidRetryData,
  imageUnsupportedFormat,
  imageUnreadable,
  imageSelectionUnreadable,
  imageTooLarge,
  cannotReportEmptyReply,
  reportNoteTooLong,
}

class ValidationFailure extends Failure {
  const ValidationFailure(this.error, {this.limit})
    : super(FailureKind.validation);

  final ValidationError error;

  final int? limit;

  @override
  List<Object?> get props => [kind, detail, error, limit];
}
