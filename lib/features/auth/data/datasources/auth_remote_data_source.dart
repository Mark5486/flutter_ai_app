import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_ai_app/core/constants/local_storage_keys.dart';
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
  Future<void> deleteAccount({String? password});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;
  final SharedPreferences? _preferences;

  AuthRemoteDataSourceImpl({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
    GoogleSignIn? googleSignIn,
    SharedPreferences? preferences,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn(),
       _preferences = preferences;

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

  @override
  Future<void> deleteAccount({String? password}) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }

    await _reauthenticate(user, password);
    await _deleteUserDocuments(user.uid);
    await user.delete();

    if (!kIsWeb) {
      try {
        await _googleSignIn.signOut();
      } catch (_) {}
    }

    await _clearLocalData();
  }

  Future<void> _reauthenticate(User user, String? password) async {
    if (user.isAnonymous) return;

    final providerId =
        user.providerData.isEmpty
            ? 'password'
            : user.providerData.first.providerId;

    if (providerId.contains('google')) {
      if (kIsWeb) {
        await user.reauthenticateWithPopup(GoogleAuthProvider());
        return;
      }

      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw const FormatException('CANCELED_BY_USER');
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await user.reauthenticateWithCredential(credential);
      return;
    }

    final email = user.email;
    final secret = password ?? '';
    if (email == null || email.isEmpty || secret.isEmpty) {
      throw FirebaseAuthException(code: 'requires-recent-login');
    }

    await user.reauthenticateWithCredential(
      EmailAuthProvider.credential(email: email, password: secret),
    );
  }

  Future<void> _deleteUserDocuments(String uid) async {
    final userDoc = _firestore.collection('users').doc(uid);
    final chats = await userDoc.collection('chats').get();

    for (final chat in chats.docs) {
      await _deleteCollection(chat.reference.collection('messages'));
      await chat.reference.delete();
    }

    await userDoc.delete();
  }

  Future<void> _deleteCollection(
    CollectionReference<Map<String, dynamic>> collection,
  ) async {
    const int chunkSize = 300;

    for (var round = 0; round < 100; round++) {
      final snapshot = await collection.limit(chunkSize).get();
      if (snapshot.docs.isEmpty) return;

      final batch = _firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();

      if (snapshot.docs.length < chunkSize) return;
    }
  }

  Future<void> _clearLocalData() async {
    final preferences = _preferences;
    if (preferences == null) return;

    try {
      final cachedKeys =
          preferences
              .getKeys()
              .where(
                (key) => key.startsWith(LocalStorageKeys.cachedMessagesPrefix),
              )
              .toList();

      for (final key in cachedKeys) {
        await preferences.remove(key);
      }

      await preferences.remove(LocalStorageKeys.userId);
      await preferences.remove(LocalStorageKeys.userEmail);
      await preferences.remove(LocalStorageKeys.userName);
      await preferences.remove(LocalStorageKeys.authToken);
      await preferences.remove(LocalStorageKeys.lastConversationId);
    } catch (_) {}
  }

  Future<void> _saveUserToFirestore(UserModel user) async {
    final userDoc = _firestore.collection('users').doc(user.uid);

    final Map<String, dynamic> userData = user.toMap();
    userData['lastLoginAt'] = FieldValue.serverTimestamp();

    await userDoc.set(userData, SetOptions(merge: true));
  }
}
