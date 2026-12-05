import 'dart:convert';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Stream<UserModel?> get authStateChanges;
  Future<UserModel?> getCurrentUser();
  Future<UserModel> loginWithEmail(String email, String password);
  Future<UserModel> registerWithEmail(
    String name,
    String email,
    String password,
  );
  Future<UserModel> signInWithGoogle();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> logout();
  Future<UserModel> updateProfilePhoto({required String photoBase64});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;

  AuthRemoteDataSourceImpl({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
    GoogleSignIn? googleSignIn,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn();

  @override
  Stream<UserModel?> get authStateChanges {
    return _firebaseAuth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      return _withCustomPhoto(UserModel.fromFirebaseUser(user));
    });
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;
    return _withCustomPhoto(UserModel.fromFirebaseUser(user));
  }

  Future<UserModel> _withCustomPhoto(UserModel user) async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .get()
          .timeout(const Duration(seconds: 5));
      final photoBase64 = snapshot.data()?['photoBase64'] as String?;
      if (photoBase64 == null || photoBase64.isEmpty) return user;
      return user.copyWith(photoBase64: photoBase64);
    } catch (_) {
      return user;
    }
  }

  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return UserModel.fromFirebaseUser(credential.user!);
  }

  @override
  Future<UserModel> registerWithEmail(
    String name,
    String email,
    String password,
  ) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await credential.user?.updateDisplayName(name);
    await credential.user?.reload();
    final updatedUser = _firebaseAuth.currentUser!;

    final userModel = UserModel.fromFirebaseUser(updatedUser);

    await _saveUserToFirestore(userModel);
    return userModel;
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    if (kIsWeb) {
      try {
        final userCredential = await _firebaseAuth.signInWithPopup(
          GoogleAuthProvider(),
        );
        final webUser = UserModel.fromFirebaseUser(userCredential.user!);
        await _saveUserToFirestore(webUser);
        return webUser;
      } on FirebaseAuthException catch (e) {
        if (e.code == 'popup-closed-by-user' ||
            e.code == 'cancelled-popup-request' ||
            e.code == 'user-cancelled') {
          throw const FormatException('CANCELED_BY_USER');
        }
        rethrow;
      }
    }
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      throw const FormatException('CANCELED_BY_USER');
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _firebaseAuth.signInWithCredential(credential);
    final userModel = UserModel.fromFirebaseUser(userCredential.user!);
    await _saveUserToFirestore(userModel);
    return userModel;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> logout() async {
    if (kIsWeb) {
      await _firebaseAuth.signOut();
      return;
    }
    await Future.wait([_firebaseAuth.signOut(), _googleSignIn.signOut()]);
  }

  @override
  Future<UserModel> updateProfilePhoto({required String photoBase64}) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }

    await _firestore.collection('users').doc(user.uid).set({
      'photoBase64': photoBase64,
      'photoUpdatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    return UserModel.fromFirebaseUser(user).copyWith(photoBase64: photoBase64);
  }

  Future<void> _saveUserToFirestore(UserModel user) async {
    final userDoc = _firestore.collection('users').doc(user.uid);

    final Map<String, dynamic> userData = user.toMap();
    userData['lastLoginAt'] = FieldValue.serverTimestamp();

    await userDoc.set(userData, SetOptions(merge: true));
  }
}
