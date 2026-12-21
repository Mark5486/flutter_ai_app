import 'package:equatable/equatable.dart';

import '../../../../core/errors/failure_kind.dart';

abstract class AuthFailure extends Equatable {
  const AuthFailure(this.kind, {this.detail, this.code});

  final FailureKind kind;
  final String? detail;
  final String? code;

  @override
  List<Object?> get props => [kind, detail, code];
}

class InvalidEmailPasswordFailure extends AuthFailure {
  const InvalidEmailPasswordFailure([String? detail])
    : super(FailureKind.authInvalidCredentials, detail: detail);
}

class EmailAlreadyInUseFailure extends AuthFailure {
  const EmailAlreadyInUseFailure([String? detail])
    : super(FailureKind.authEmailInUse, detail: detail);
}

class WeakPasswordFailure extends AuthFailure {
  const WeakPasswordFailure([String? detail])
    : super(FailureKind.authWeakPassword, detail: detail);
}

class UserNotFoundFailure extends AuthFailure {
  const UserNotFoundFailure([String? detail])
    : super(FailureKind.authUserNotFound, detail: detail);
}

class GoogleSignInCancelledFailure extends AuthFailure {
  const GoogleSignInCancelledFailure([String? detail])
    : super(FailureKind.authGoogleCancelled, detail: detail);
}

class GoogleSignInUnavailableFailure extends AuthFailure {
  const GoogleSignInUnavailableFailure([String? detail])
    : super(FailureKind.authGoogleUnavailable, detail: detail);
}

class NetworkAuthFailure extends AuthFailure {
  const NetworkAuthFailure([String? detail])
    : super(FailureKind.authNetwork, detail: detail);
}

class ServerAuthFailure extends AuthFailure {
  const ServerAuthFailure([String? detail, String? code])
    : super(FailureKind.authServer, detail: detail, code: code);
}

class ReauthenticationRequiredFailure extends AuthFailure {
  const ReauthenticationRequiredFailure([String? detail])
    : super(FailureKind.authReauthenticationRequired, detail: detail);
}
