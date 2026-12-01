import 'package:firebase_auth/firebase_auth.dart';

import 'exceptions.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

mixin FirebaseErrorHandler {
  Exception handleFirebaseException(Object error) {
    if (error is FirebaseAuthException) {
      return _handleAuthException(error);
    }

    return ServerException(error.toString());
  }

  AuthenticationException _handleAuthException(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return AuthenticationException(CurrentL10n.strings.authInvalidEmail);

      case 'user-disabled':
        return AuthenticationException(CurrentL10n.strings.authUserDisabled);

      case 'user-not-found':
        return AuthenticationException(CurrentL10n.strings.authUserNotFound);

      case 'wrong-password':
      case 'invalid-credential':
        return AuthenticationException(
          CurrentL10n.strings.authWrongCredentials,
        );

      case 'email-already-in-use':
        return AuthenticationException(CurrentL10n.strings.authEmailInUse);

      case 'weak-password':
        return AuthenticationException(CurrentL10n.strings.authWeakPassword);

      case 'too-many-requests':
        return AuthenticationException(CurrentL10n.strings.authTooManyRequests);

      case 'network-request-failed':
        return AuthenticationException(CurrentL10n.strings.authCheckConnection);

      default:
        return AuthenticationException(
          error.message ?? CurrentL10n.strings.authGenericError,
        );
    }
  }
}
