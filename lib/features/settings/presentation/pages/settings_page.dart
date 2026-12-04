import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_ai_app/core/theme/app_theme.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/settings/presentation/cubit/settings_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.settings)),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              _SectionTitle(text: context.l10n.appearance),
              _ChoiceTile(
                icon: Icons.brightness_auto_rounded,
                label: context.l10n.themeSystem,
                selected: state.themeMode == ThemeMode.system,
                onTap:
                    () => context.read<SettingsCubit>().setThemeMode(
                      ThemeMode.system,
                    ),
              ),
              _ChoiceTile(
                icon: Icons.light_mode_rounded,
                label: context.l10n.themeLight,
                selected: state.themeMode == ThemeMode.light,
                onTap:
                    () => context.read<SettingsCubit>().setThemeMode(
                      ThemeMode.light,
                    ),
              ),
              _ChoiceTile(
                icon: Icons.dark_mode_rounded,
                label: context.l10n.themeDark,
                selected: state.themeMode == ThemeMode.dark,
                onTap:
                    () => context.read<SettingsCubit>().setThemeMode(
                      ThemeMode.dark,
                    ),
              ),
              const SizedBox(height: 24),
              _SectionTitle(text: context.l10n.language),
              _ChoiceTile(
                icon: Icons.translate_rounded,
                label: context.l10n.themeSystem,
                selected: state.settings.followsSystemLanguage,
                onTap: () => context.read<SettingsCubit>().setLanguage(null),
              ),
              _ChoiceTile(
                icon: Icons.abc_rounded,
                label: context.l10n.languageArabic,
                selected: state.locale?.languageCode == 'ar',
                onTap: () => context.read<SettingsCubit>().setLanguage('ar'),
              ),
              _ChoiceTile(
                icon: Icons.language_rounded,
                label: context.l10n.languageEnglish,
                selected: state.locale?.languageCode == 'en',
                onTap: () => context.read<SettingsCubit>().setLanguage('en'),
              ),
              const SizedBox(height: 24),
              _SectionTitle(text: context.l10n.account),
              _ChoiceTile(
                icon: Icons.logout_rounded,
                label: context.l10n.logout,
                selected: false,
                onTap: () async {
                  final auth = context.read<AuthCubit>();
                  await auth.logout();
                  if (!context.mounted) {
                    return;
                  }
                  final authState = auth.state;
                  if (authState is AuthFailureState) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(authState.message)));
                    return;
                  }
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.register,
                    (route) => false,
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                Icon(icon, size: 20, color: AppTheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                if (selected)
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 20,
                    color: AppTheme.accent,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
