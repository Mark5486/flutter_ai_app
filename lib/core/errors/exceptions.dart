import 'failure_kind.dart';

abstract class AppException implements Exception {
  const AppException(this.kind, {this.detail});

  final FailureKind kind;
  final String? detail;

  @override
  String toString() => detail ?? kind.name;
}

class ServerException extends AppException {
  const ServerException([String? detail])
    : super(FailureKind.server, detail: detail);
}

class NetworkException extends AppException {
  const NetworkException([String? detail])
    : super(FailureKind.network, detail: detail);
}

class CacheException extends AppException {
  const CacheException([String? detail])
    : super(FailureKind.cache, detail: detail);
}

class AuthenticationException extends AppException {
  const AuthenticationException([String? detail])
    : super(FailureKind.auth, detail: detail);
}

class PermissionException extends AppException {
  const PermissionException([String? detail])
    : super(FailureKind.permission, detail: detail);
}

class FileException extends AppException {
  const FileException([String? detail])
    : super(FailureKind.file, detail: detail);
}

class AIException extends AppException {
  const AIException([String? detail]) : super(FailureKind.ai, detail: detail);
}
