import 'package:flutter_ai_app/core/errors/failure_kind.dart';
import 'package:flutter_ai_app/core/errors/failures.dart';
import 'package:flutter_ai_app/features/auth/domain/failures/auth_failure.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';

import 'current_l10n.dart';

String localizeFailure(FailureKind kind) {
  final AppLocalizations strings = CurrentL10n.strings;

  return switch (kind) {
    FailureKind.server => strings.errServer,
    FailureKind.network => strings.errNetwork,
    FailureKind.cache => strings.errCache,
    FailureKind.auth => strings.errAuth,
    FailureKind.permission => strings.errPermission,
    FailureKind.file => strings.errFile,
    FailureKind.ai => strings.errAi,

    FailureKind.validation => strings.errUnknown,
    FailureKind.unknown => strings.errUnknown,
    FailureKind.authInvalidCredentials => strings.authWrongCredentials,
    FailureKind.authEmailInUse => strings.authEmailInUseLong,
    FailureKind.authWeakPassword => strings.authWeakPasswordLong,
    FailureKind.authUserNotFound => strings.authNoAccountForEmail,
    FailureKind.authGoogleCancelled => strings.authGoogleCancelled,
    FailureKind.authGoogleUnavailable => strings.authGoogleUnavailable,
    FailureKind.authNetwork => strings.authCheckConnectionRetry,
    FailureKind.authServer => strings.authServerConnection,
    FailureKind.authReauthenticationRequired => strings.authReauthRequired,
  };
}

String localizeValidationError(
  ValidationError error, {
  required AppLocalizations strings,
  int? limit,
}) {
  return switch (error) {
    ValidationError.invalidChatId => strings.invalidChatId,
    ValidationError.invalidEditData => strings.invalidEditData,
    ValidationError.cannotSendEmpty => strings.cannotSendEmpty,
    ValidationError.cannotSaveEmpty => strings.cannotSaveEmpty,
    ValidationError.messageTooLong => strings.messageTooLong(limit ?? 6000),
    ValidationError.invalidRetryData => strings.invalidRetryData,
    ValidationError.imageUnsupportedFormat => strings.imageUnsupportedFormat,
    ValidationError.imageUnreadable => strings.imageReadFailed,
    ValidationError.imageSelectionUnreadable => strings.imageReadSelectedFailed,
    ValidationError.imageTooLarge => strings.imageTooLarge(limit ?? 5),
    ValidationError.cannotReportEmptyReply => strings.reportEmptyReply,
    ValidationError.reportNoteTooLong => strings.reportNoteTooLong(
      limit ?? 500,
    ),
  };
}

extension FailureMessage on Failure {
  String get message => switch (this) {
    ValidationFailure(:final error, :final limit) => localizeValidationError(
      error,
      strings: CurrentL10n.strings,
      limit: limit,
    ),
    _ => detail ?? localizeFailure(kind),
  };
}

extension AuthFailureMessage on AuthFailure {
  String get message => detail ?? localizeFailure(kind);
}
