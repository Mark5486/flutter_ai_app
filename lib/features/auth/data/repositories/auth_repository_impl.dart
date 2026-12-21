import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ai_app/core/errors/failure_mapper.dart';
import 'package:flutter_ai_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_ai_app/features/auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/failures/auth_failure.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

class AuthRepositoryImpl implements IAuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Stream<Option<UserEntity>> get authStateChanges {
    return _remoteDataSource.authStateChanges.map(
      (userModel) => optionOf(userModel),
    );
  }

  @override
  Future<Option<UserEntity>> getCurrentUser() async {
    final user = await _remoteDataSource.getCurrentUser();
    return optionOf(user);
  }

  @override
  Future<Either<AuthFailure, UserEntity>> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.loginWithEmail(email, password);
      return Right(user);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } on FirebaseException catch (e) {
      return Left(
        ServerAuthFailure(
          e.message ?? CurrentL10n.strings.authServerConnection,
        ),
      );
    } catch (e) {
      return Left(_unexpected(e));
    }
  }

  @override
  Future<Either<AuthFailure, UserEntity>> registerWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.registerWithEmail(
        name,
        email,
        password,
      );

      return Right(user);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } on FirebaseException catch (e) {
      return Left(
        ServerAuthFailure(
          e.message ?? CurrentL10n.strings.authServerConnection,
        ),
      );
    } catch (e) {
      return Left(_unexpected(e));
    }
  }

  @override
  Future<Either<AuthFailure, UserEntity>> signInWithGoogle() async {
    try {
      final user = await _remoteDataSource.signInWithGoogle();
      return Right(user);
    } on FormatException catch (e) {
      if (e.message == 'CANCELED_BY_USER') {
        return const Left(GoogleSignInCancelledFailure());
      }
      return Left(_unexpected(e));
    } on PlatformException catch (e) {
      if (e.code == 'sign_in_canceled') {
        return const Left(GoogleSignInCancelledFailure());
      }
      final platformMessage = e.message ?? '';
      if (e.code == 'sign_in_failed' &&
          (platformMessage.contains('ApiException: 10') ||
              platformMessage.contains('DEVELOPER_ERROR'))) {
        return const Left(GoogleSignInUnavailableFailure());
      }
      return Left(
        ServerAuthFailure(e.message ?? CurrentL10n.strings.authGoogleError),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'operation-not-allowed' ||
          e.code == 'internal-error' ||
          e.code == 'missing-android-api-key') {
        return const Left(GoogleSignInUnavailableFailure());
      }
      return Left(_handleFirebaseAuthException(e));
    } catch (e) {
      return Left(_unexpected(e));
    }
  }

  @override
  Future<Either<AuthFailure, Unit>> sendPasswordResetEmail(String email) async {
    try {
      await _remoteDataSource.sendPasswordResetEmail(email);
      return const Right(unit);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } catch (e) {
      return Left(_unexpected(e));
    }
  }

  @override
  Future<Either<AuthFailure, Unit>> logout() async {
    try {
      await _remoteDataSource.logout();
      return const Right(unit);
    } catch (e) {
      return Left(_unexpected(e));
    }
  }

  @override
  Future<Either<AuthFailure, UserEntity>> updateProfilePhoto({
    required String photoBase64,
  }) async {
    try {
      final user = await _remoteDataSource.updateProfilePhoto(
        photoBase64: photoBase64,
      );
      return Right(user);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } on FirebaseException catch (e) {
      if (e.code == 'network-request-failed' ||
          e.code == 'unavailable' ||
          e.code == 'retry-limit-exceeded') {
        return const Left(NetworkAuthFailure());
      }
      if (e.code == 'invalid-argument' || e.code == 'resource-exhausted') {
        return Left(ServerAuthFailure(CurrentL10n.strings.photoUpdateFailed));
      }
      return Left(
        ServerAuthFailure(
          e.message ?? CurrentL10n.strings.authServerConnection,
          e.code,
        ),
      );
    } catch (e) {
      return Left(_unexpected(e));
    }
  }

  @override
  Future<Either<AuthFailure, Unit>> deleteAccount({String? password}) async {
    try {
      await _remoteDataSource.deleteAccount(password: password);
      return const Right(unit);
    } on FormatException catch (e) {
      if (e.message == 'CANCELED_BY_USER') {
        return const Left(GoogleSignInCancelledFailure());
      }
      return Left(_unexpected(e));
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'wrong-password':
        case 'invalid-credential':
          return const Left(InvalidEmailPasswordFailure());
        case 'requires-recent-login':
        case 'user-token-expired':
          return const Left(ReauthenticationRequiredFailure());
        case 'network-request-failed':
          return const Left(NetworkAuthFailure());
        default:
          return Left(
            ServerAuthFailure(
              e.message ?? CurrentL10n.strings.authLoginProcessError,
              e.code,
            ),
          );
      }
    } on FirebaseException catch (e) {
      if (_isNetworkCode(e.code)) {
        return const Left(NetworkAuthFailure());
      }
      return Left(
        ServerAuthFailure(
          e.message ?? CurrentL10n.strings.authServerConnection,
          e.code,
        ),
      );
    } catch (e) {
      return Left(_unexpected(e));
    }
  }

  AuthFailure _unexpected(Object error) {
    if (error is FirebaseException && _isNetworkCode(error.code)) {
      return const NetworkAuthFailure();
    }

    return ServerAuthFailure(errorMessage(error));
  }

  bool _isNetworkCode(String code) =>
      code == 'network-request-failed' ||
      code == 'unavailable' ||
      code == 'deadline-exceeded' ||
      code == 'retry-limit-exceeded';

  AuthFailure _handleFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return const InvalidEmailPasswordFailure();
      case 'email-already-in-use':
        return const EmailAlreadyInUseFailure();
      case 'weak-password':
        return const WeakPasswordFailure();
      case 'network-request-failed':
        return const NetworkAuthFailure();
      default:
        return ServerAuthFailure(
          e.message ?? CurrentL10n.strings.authLoginProcessError,
          e.code,
        );
    }
  }
}
