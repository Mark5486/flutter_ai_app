import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.size, this.showRobot = true});

  final double size;
  final bool showRobot;

  @override
  Widget build(BuildContext context) {
    final photoBase64 = context.select<AuthCubit, String?>(
      (cubit) => cubit.currentUser?.photoBase64,
    );
    final photoUrl = context.select<AuthCubit, String?>(
      (cubit) => cubit.currentUser?.photoUrl,
    );

    final robot = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8E6BFF), Color(0xFF5B3DD8)],
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9F7BFF).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(
        Icons.smart_toy_rounded,
        color: Colors.white,
        size: size * 0.55,
      ),
    );

    final customPhoto = _decodePhoto(photoBase64);
    if (customPhoto != null) {
      return _circle(
        Image.memory(
          customPhoto,
          width: size,
          height: size,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) => robot,
        ),
      );
    }

    if (photoUrl == null || photoUrl.isEmpty) {
      return showRobot ? robot : const SizedBox.shrink();
    }

    return _circle(
      Image.network(
        photoUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => robot,
      ),
    );
  }

  Widget _circle(Widget child) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9F7BFF).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipOval(child: child),
    );
  }

  Uint8List? _decodePhoto(String? photoBase64) {
    if (photoBase64 == null || photoBase64.isEmpty) return null;
    try {
      final bytes = base64Decode(photoBase64);
      return bytes.isEmpty ? null : bytes;
    } catch (_) {
      return null;
    }
  }
}
