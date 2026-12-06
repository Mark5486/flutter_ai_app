import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/theme/dark_surface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/theme/app_theme.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/auth/presentation/screen/widgets/login_form.dart';
import 'package:flutter_ai_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return const DarkSurface(child: _LoginViewContent());
  }
}

class _LoginViewContent extends StatelessWidget {
  const _LoginViewContent();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailureState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: AppTheme.pageGradient),
          child: const SafeArea(
            child: Stack(
              children: [
                Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppSizes.gap20),
                    child: _GlassCard(child: LoginForm()),
                  ),
                ),
                PositionedDirectional(top: 8, end: 8, child: _LanguageToggle()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  const _LanguageToggle();

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    final isArabic =
        (settings.locale ?? Localizations.localeOf(context)).languageCode ==
        'ar';

    return TextButton.icon(
      onPressed:
          () =>
              context.read<SettingsCubit>().setLanguage(isArabic ? 'en' : 'ar'),
      icon: const Icon(Icons.language_rounded, size: AppSizes.iconSmall),
      label: Text(isArabic ? 'English' : 'العربية'),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.all(AppSizes.gap28),
      decoration: BoxDecoration(
        color: AppTheme.surface.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(AppSizes.radius28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: child,
    );
  }
}
