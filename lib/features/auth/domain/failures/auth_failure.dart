import 'package:equatable/equatable.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

abstract class AuthFailure extends Equatable {
  final String? _custom;
  final String? code;

  const AuthFailure({String? message, this.code}) : _custom = message;

  String get defaultMessage;

  String get message => _custom ?? defaultMessage;

  @override
  List<Object?> get props => [message, code];
}

class InvalidEmailPasswordFailure extends AuthFailure {
  const InvalidEmailPasswordFailure([String? message])
    : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authWrongCredentials;
}

class EmailAlreadyInUseFailure extends AuthFailure {
  const EmailAlreadyInUseFailure([String? message]) : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authEmailInUseLong;
}

class WeakPasswordFailure extends AuthFailure {
  const WeakPasswordFailure([String? message]) : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authWeakPasswordLong;
}

class UserNotFoundFailure extends AuthFailure {
  const UserNotFoundFailure([String? message]) : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authNoAccountForEmail;
}

class GoogleSignInCancelledFailure extends AuthFailure {
  const GoogleSignInCancelledFailure([String? message])
    : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authGoogleCancelled;
}

class GoogleSignInUnavailableFailure extends AuthFailure {
  const GoogleSignInUnavailableFailure([String? message])
    : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authGoogleUnavailable;
}

class NetworkAuthFailure extends AuthFailure {
  const NetworkAuthFailure([String? message]) : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authCheckConnectionRetry;
}

class ServerAuthFailure extends AuthFailure {
  const ServerAuthFailure(String message, {super.code})
    : super(message: message);

  @override
  String get defaultMessage => CurrentL10n.strings.authServerConnection;
}
