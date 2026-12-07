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
    FailureKind.unknown => strings.errUnknown,
    FailureKind.authInvalidCredentials => strings.authWrongCredentials,
    FailureKind.authEmailInUse => strings.authEmailInUseLong,
    FailureKind.authWeakPassword => strings.authWeakPasswordLong,
    FailureKind.authUserNotFound => strings.authNoAccountForEmail,
    FailureKind.authGoogleCancelled => strings.authGoogleCancelled,
    FailureKind.authGoogleUnavailable => strings.authGoogleUnavailable,
    FailureKind.authNetwork => strings.authCheckConnectionRetry,
    FailureKind.authServer => strings.authServerConnection,
  };
}

extension FailureMessage on Failure {
  String get message => detail ?? localizeFailure(kind);
}

extension AuthFailureMessage on AuthFailure {
  String get message => detail ?? localizeFailure(kind);
}
