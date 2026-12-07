import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

import 'exceptions.dart';

mixin FirebaseErrorHandler {
  Exception handleFirebaseException(Object error) {
    if (error is FirebaseAuthException) {
      return _handleAuthException(error);
    }

    return ServerException(error.toString());
  }

  AuthenticationException _handleAuthException(FirebaseAuthException error) {
    final strings = CurrentL10n.strings;

    return switch (error.code) {
      'invalid-email' => AuthenticationException(strings.authInvalidEmail),
      'user-disabled' => AuthenticationException(strings.authUserDisabled),
      'user-not-found' => AuthenticationException(strings.authUserNotFound),
      'wrong-password' || 'invalid-credential' => AuthenticationException(
        strings.authWrongCredentials,
      ),
      'email-already-in-use' => AuthenticationException(strings.authEmailInUse),
      'weak-password' => AuthenticationException(strings.authWeakPassword),
      'too-many-requests' => AuthenticationException(
        strings.authTooManyRequests,
      ),
      'network-request-failed' => AuthenticationException(
        strings.authCheckConnection,
      ),
      _ => AuthenticationException(error.message ?? strings.authGenericError),
    };
  }
}
