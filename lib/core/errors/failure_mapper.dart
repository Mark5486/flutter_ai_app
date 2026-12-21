import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

import 'exceptions.dart';
import 'failure_kind.dart';
import 'failures.dart';

Failure mapError(Object error) {
  if (error is Failure) {
    return error;
  }

  if (error is AppException) {
    return failureFromKind(error.kind, error.detail);
  }

  if (error is FirebaseAuthException) {
    return failureFromKind(_kindForAuthCode(error.code), errorMessage(error));
  }

  if (error is FirebaseException) {
    return failureFromKind(
      _kindForFirebaseCode(error.code),
      errorMessage(error),
    );
  }

  if (error is http.ClientException || error is TimeoutException) {
    return const NetworkFailure();
  }

  final typeName = error.runtimeType.toString();

  if (typeName == 'SocketException' ||
      typeName == 'HttpException' ||
      typeName == 'HandshakeException') {
    return const NetworkFailure();
  }

  if (typeName == 'FileSystemException') {
    return FileFailure(errorMessage(error));
  }

  final message = errorMessage(error);

  return message == null ? const UnknownFailure() : UnknownFailure(message);
}

Failure failureFromKind(FailureKind kind, [String? detail]) {
  return switch (kind) {
    FailureKind.server => ServerFailure(detail),
    FailureKind.network => NetworkFailure(detail),
    FailureKind.cache => CacheFailure(detail),
    FailureKind.auth => AuthenticationFailure(detail),
    FailureKind.permission => PermissionFailure(detail),
    FailureKind.file => FileFailure(detail),
    FailureKind.ai => AIFailure(detail),
    FailureKind.validation => const UnknownFailure(),
    FailureKind.unknown => UnknownFailure(detail),
    FailureKind.authInvalidCredentials ||
    FailureKind.authEmailInUse ||
    FailureKind.authWeakPassword ||
    FailureKind.authUserNotFound ||
    FailureKind.authGoogleCancelled ||
    FailureKind.authGoogleUnavailable ||
    FailureKind.authNetwork ||
    FailureKind.authServer ||
    FailureKind.authReauthenticationRequired => UnknownFailure(detail),
  };
}

String? errorMessage(Object error) {
  final String raw;

  switch (error) {
    case AppException(:final detail):
      return detail;
    case FirebaseAuthException(:final message):
      raw = message ?? '';
    case FirebaseException(:final message):
      raw = message ?? '';
    case StateError(:final message):
      raw = message;
    case ArgumentError(:final message):
      raw = message?.toString() ?? '';
    case FormatException(:final message):
      raw = message;
    default:
      raw = error.toString();
  }

  return _clean(raw);
}

const List<String> _wrapperPrefixes = [
  'Bad state: ',
  'Exception: ',
  'FormatException: ',
  'ArgumentError: ',
  'Error: ',
];

const List<String> _noisePrefixes = [
  'SocketException',
  'ClientException',
  'FileSystemException',
  'HandshakeException',
  'TimeoutException',
  'PlatformException',
  'UnsupportedError',
  'UnimplementedError',
  'NoSuchMethodError',
  'TypeError',
];

String? _clean(String raw) {
  var text = raw.trim();

  for (final prefix in _wrapperPrefixes) {
    if (text.startsWith(prefix)) {
      text = text.substring(prefix.length).trim();
      break;
    }
  }

  if (text.isEmpty) {
    return null;
  }

  for (final prefix in _noisePrefixes) {
    if (text.startsWith(prefix)) {
      return null;
    }
  }

  return text;
}

FailureKind _kindForFirebaseCode(String code) {
  return switch (code) {
    'permission-denied' => FailureKind.permission,
    'unauthenticated' => FailureKind.auth,
    'unavailable' ||
    'deadline-exceeded' ||
    'cancelled' ||
    'network-request-failed' ||
    'retry-limit-exceeded' => FailureKind.network,
    _ => FailureKind.server,
  };
}

FailureKind _kindForAuthCode(String code) {
  return switch (code) {
    'no-current-user' || 'unauthenticated' => FailureKind.auth,
    'network-request-failed' || 'unavailable' => FailureKind.network,
    _ => FailureKind.auth,
  };
}
