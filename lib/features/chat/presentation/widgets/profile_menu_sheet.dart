import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_ai_app/features/auth/data/utils/profile_photo_encoder.dart';
import 'package:flutter_ai_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/chat/presentation/widgets/profile_avatar.dart';
import 'package:flutter_ai_app/features/settings/presentation/cubit/settings_cubit.dart';

const int _maxPickedPhotoBytes = 25 * 1024 * 1024;

Future<void> showProfileMenuSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: const Color(0xFF151027),
    barrierColor: Colors.black54,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => const ProfileMenuSheet(),
  );
}

class ProfileMenuSheet extends StatefulWidget {
  const ProfileMenuSheet({super.key});

  @override
  State<ProfileMenuSheet> createState() => _ProfileMenuSheetState();
}

class _ProfileMenuSheetState extends State<ProfileMenuSheet> {
  bool _updatingPhoto = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = context.select<AuthCubit, UserEntity?>(
      (cubit) => cubit.currentUser,
    );
    final settings = context.watch<SettingsCubit>();
    final isArabic = settings.state.locale?.languageCode == 'ar';

    final displayName = user?.displayName?.trim();
    final title =
        (displayName != null && displayName.isNotEmpty)
            ? displayName
            : (user?.email ?? '');

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
            child: Row(
              children: [
                const ProfileAvatar(size: 56),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (user?.email != null && user!.email.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          user.email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: Colors.white.withValues(alpha: 0.06)),
          const SizedBox(height: 4),
          _SheetAction(
            icon: Icons.add_a_photo_rounded,
            label: l10n.changePhoto,
            trailing:
                _updatingPhoto
                    ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                    : null,
            onTap: _updatingPhoto ? null : _changePhoto,
          ),
          _SheetAction(
            icon: Icons.translate_rounded,
            label: l10n.language,
            trailingText: isArabic ? 'العربية' : 'English',
            onTap: _updatingPhoto ? null : _toggleLanguage,
          ),
          _SheetAction(
            icon: Icons.logout_rounded,
            label: l10n.logout,
            isDestructive: true,
            onTap: _updatingPhoto ? null : _signOut,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Future<void> _changePhoto() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final auth = context.read<AuthCubit>();

    List<PlatformFile> files;
    try {
      files = await FilePicker.pickFiles(type: FileType.image);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.photoUpdateFailed)));
      return;
    }

    if (files.isEmpty) return;

    final file = files.first;
    final pickedSize = await file.length();
    if (pickedSize != null && pickedSize > _maxPickedPhotoBytes) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.photoTooLarge)));
      return;
    }

    if (!mounted) return;
    setState(() => _updatingPhoto = true);

    try {
      final bytes = await file.readAsBytes();
      if (bytes.isEmpty) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.photoUnsupportedType)),
        );
        return;
      }

      final photoBase64 = await compute(encodeProfilePhotoBase64, bytes);
      if (photoBase64 == null) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.photoUnsupportedType)),
        );
        return;
      }

      await auth.updateProfilePhoto(photoBase64: photoBase64);

      final state = auth.state;
      if (state is AuthFailureState) {
        messenger.showSnackBar(SnackBar(content: Text(state.message)));
        return;
      }

      messenger.showSnackBar(SnackBar(content: Text(l10n.photoUpdated)));
      navigator.maybePop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.photoUpdateFailed)));
    } finally {
      if (mounted) {
        setState(() => _updatingPhoto = false);
      }
    }
  }

  Future<void> _toggleLanguage() async {
    final settings = context.read<SettingsCubit>();
    final isArabic = settings.state.locale?.languageCode == 'ar';
    await settings.setLanguage(isArabic ? 'en' : 'ar');
  }

  Future<void> _signOut() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final auth = context.read<AuthCubit>();

    await auth.logout();

    final state = auth.state;
    if (state is AuthFailureState) {
      messenger.showSnackBar(SnackBar(content: Text(state.message)));
      return;
    }

    navigator.pushNamedAndRemoveUntil(AppRoutes.register, (route) => false);
  }
}

class _SheetAction extends StatelessWidget {
  const _SheetAction({
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
    this.trailingText,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;
  final String? trailingText;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? const Color(0xFFFF7A90) : Colors.white;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
      leading: Icon(icon, color: color.withValues(alpha: 0.9), size: 22),
      title: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing:
          trailing ??
          (trailingText == null
              ? null
              : Text(
                trailingText!,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 13,
                ),
              )),
    );
  }
}
