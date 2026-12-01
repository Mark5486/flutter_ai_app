import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

abstract class AppException implements Exception {
  final String? _custom;

  const AppException([String? message]) : _custom = message;

  String get defaultMessage;

  String get message => _custom ?? defaultMessage;

  @override
  String toString() => message;
}

class ServerException extends AppException {
  const ServerException([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errServer;
}

class NetworkException extends AppException {
  const NetworkException([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errNetwork;
}

class CacheException extends AppException {
  const CacheException([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errCache;
}

class AuthenticationException extends AppException {
  const AuthenticationException([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errAuth;
}

class PermissionException extends AppException {
  const PermissionException([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errPermission;
}

class FileException extends AppException {
  const FileException([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errFile;
}

class AIException extends AppException {
  const AIException([super.message]);

  @override
  String get defaultMessage => CurrentL10n.strings.errAi;
}
