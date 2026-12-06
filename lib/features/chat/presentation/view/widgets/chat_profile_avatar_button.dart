part of '../chat_view.dart';

class _ProfileAvatarButton extends StatelessWidget {
  const _ProfileAvatarButton({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.account,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => showProfileMenuSheet(context),
        child: ProfileAvatar(size: size),
      ),
    );
  }
}
