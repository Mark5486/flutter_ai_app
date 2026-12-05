import 'package:firebase_auth/firebase_auth.dart' as firebase;
import '../../domain/entities/user_entity.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.email,
    super.displayName,
    super.photoUrl,
    super.photoBase64,
    super.phoneNumber,
    super.isEmailVerified = false,
    required super.provider,
    super.createdAt,
    super.lastLoginAt,
  });

  factory UserModel.fromFirebaseUser(firebase.User user) {
    AuthProvider authProvider = AuthProvider.email;

    if (user.isAnonymous) {
      authProvider = AuthProvider.anonymous;
    } else if (user.providerData.isNotEmpty) {
      final providerId = user.providerData.first.providerId;
      if (providerId.contains('google')) {
        authProvider = AuthProvider.google;
      } else if (providerId.contains('apple')) {
        authProvider = AuthProvider.apple;
      }
    }

    return UserModel(
      uid: user.uid,
      email: user.email ?? (user.isAnonymous ? 'guest@app.com' : ''),
      displayName:
          user.displayName ??
          (user.isAnonymous ? CurrentL10n.strings.guestName : null),
      photoUrl: user.photoURL,
      phoneNumber: user.phoneNumber,
      isEmailVerified: user.emailVerified,
      provider: authProvider,
      createdAt: user.metadata.creationTime,
      lastLoginAt: user.metadata.lastSignInTime,
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    final createdAt = map['createdAt'] as int?;
    final lastLoginAt = map['lastLoginAt'] as int?;
    final providerName = map['provider'] as String?;

    return UserModel(
      uid: uid,
      email: map['email'] as String? ?? '',
      displayName: map['displayName'] as String?,
      photoUrl: map['photoUrl'] as String?,
      photoBase64: map['photoBase64'] as String?,
      phoneNumber: map['phoneNumber'] as String?,
      isEmailVerified: map['isEmailVerified'] as bool? ?? false,
      provider: AuthProvider.values.firstWhere(
        (e) => e.name == providerName,
        orElse: () => AuthProvider.email,
      ),
      createdAt:
          createdAt != null
              ? DateTime.fromMillisecondsSinceEpoch(createdAt)
              : null,
      lastLoginAt:
          lastLoginAt != null
              ? DateTime.fromMillisecondsSinceEpoch(lastLoginAt)
              : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'phoneNumber': phoneNumber,
      'isEmailVerified': isEmailVerified,
      'provider': provider.name,
      'createdAt': createdAt?.millisecondsSinceEpoch,
      'lastLoginAt': DateTime.now().millisecondsSinceEpoch,
    };
  }

  @override
  UserModel copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? photoUrl,
    String? photoBase64,
    String? phoneNumber,
    bool? isEmailVerified,
    AuthProvider? provider,
    DateTime? createdAt,
    DateTime? lastLoginAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      photoBase64: photoBase64 ?? this.photoBase64,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      provider: provider ?? this.provider,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    );
  }
}
