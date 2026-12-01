import 'package:equatable/equatable.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

abstract class Failure extends Equatable {
  final String? _custom;

  const Failure([String? message]) : _custom = message;

  String get defaultMessage;

  String get message => _custom ?? defaultMessage;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errServer;
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errNetwork;
}

class CacheFailure extends Failure {
  const CacheFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errCache;
}

class AuthenticationFailure extends Failure {
  const AuthenticationFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errAuth;
}

class PermissionFailure extends Failure {
  const PermissionFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errPermission;
}

class FileFailure extends Failure {
  const FileFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errFile;
}

class AIFailure extends Failure {
  const AIFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errAi;
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errUnknown;
}
