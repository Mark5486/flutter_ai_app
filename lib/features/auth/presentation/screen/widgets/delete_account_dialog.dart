import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_ai_app/core/theme/app_theme.dart';
import 'package:flutter_ai_app/core/widgets/custom_text_field.dart';
import 'package:flutter_ai_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const Color _destructive = Color(0xFFFF7A90);

Future<bool> showDeleteAccountDialog(BuildContext context) async {
  final deleted = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const DeleteAccountDialog(),
  );

  return deleted ?? false;
}

enum _DeleteStep { confirm, password, working, done }

class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key});

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final TextEditingController _passwordController = TextEditingController();
  _DeleteStep _step = _DeleteStep.confirm;
  String? _error;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  bool get _needsPassword {
    final provider = context.read<AuthCubit>().currentUser?.provider;
    return provider == null || provider == AuthProvider.email;
  }

  Future<void> _start() async {
    if (!_needsPassword) {
      await _delete(null);
      return;
    }

    setState(() {
      _error = null;
      _step = _DeleteStep.password;
    });
  }

  Future<void> _delete(String? password) async {
    final auth = context.read<AuthCubit>();

    setState(() {
      _error = null;
      _step = _DeleteStep.working;
    });

    await auth.deleteAccount(password: password);
    if (!mounted) return;

    final state = auth.state;
    if (state is AuthFailureState) {
      setState(() {
        _error = state.message;
        _step = _needsPassword ? _DeleteStep.password : _DeleteStep.confirm;
      });
      return;
    }

    setState(() => _step = _DeleteStep.done);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return PopScope(
      canPop: _step != _DeleteStep.working,
      child: AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius20),
        ),
        titlePadding: const EdgeInsets.fromLTRB(
          AppSizes.paddingLarge,
          AppSizes.paddingLarge,
          AppSizes.paddingLarge,
          AppSizes.paddingSmall,
        ),
        contentPadding: const EdgeInsets.fromLTRB(
          AppSizes.paddingLarge,
          0,
          AppSizes.paddingLarge,
          AppSizes.paddingMedium,
        ),
        title: Text(
          switch (_step) {
            _DeleteStep.confirm => l10n.deleteAccountTitle,
            _DeleteStep.password => l10n.deleteAccount,
            _DeleteStep.working => l10n.deleteAccountDeleting,
            _DeleteStep.done => l10n.deleteAccountDoneTitle,
          },
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        content: _buildContent(context),
        actions: _buildActions(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final l10n = context.l10n;
    final bodyStyle = TextStyle(
      fontSize: 13.5,
      height: 1.5,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.75),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_step == _DeleteStep.confirm)
          Text(l10n.deleteAccountWarning, style: bodyStyle),
        if (_step == _DeleteStep.password) ...[
          Text(l10n.deleteAccountPasswordPrompt, style: bodyStyle),
          const SizedBox(height: AppSizes.paddingMedium),
          CustomTextField(
            controller: _passwordController,
            label: l10n.password,
            prefixIcon: Icons.lock_rounded,
            isPassword: true,
          ),
        ],
        if (_step == _DeleteStep.working)
          const Center(
            child: SizedBox(
              width: AppSizes.paddingLarge,
              height: AppSizes.paddingLarge,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
          ),
        if (_step == _DeleteStep.done)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: AppSizes.iconLarge,
                color: AppTheme.accent,
              ),
              const SizedBox(width: AppSizes.gap10),
              Expanded(
                child: Text(l10n.deleteAccountDoneBody, style: bodyStyle),
              ),
            ],
          ),
        if (_error != null) ...[
          const SizedBox(height: AppSizes.paddingMedium),
          Text(
            _error!,
            style: const TextStyle(fontSize: 12.5, color: _destructive),
          ),
        ],
      ],
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    final l10n = context.l10n;

    switch (_step) {
      case _DeleteStep.working:
        return const <Widget>[];

      case _DeleteStep.done:
        return [
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.done),
          ),
        ];

      case _DeleteStep.confirm:
        return [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: _start,
            child: Text(
              l10n.deleteAccountConfirm,
              style: const TextStyle(
                color: _destructive,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ];

      case _DeleteStep.password:
        return [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => _delete(_passwordController.text),
            child: Text(
              l10n.deleteAccountConfirm,
              style: const TextStyle(
                color: _destructive,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ];
    }
  }
}
