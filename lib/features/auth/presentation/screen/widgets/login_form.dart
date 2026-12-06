import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_ai_app/features/auth/presentation/screen/widgets/auth_header.dart';
import 'package:flutter_ai_app/core/widgets/custom_primary_button.dart';
import 'package:flutter_ai_app/core/widgets/custom_social_button.dart';
import 'package:flutter_ai_app/core/widgets/custom_text_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ai_app/core/utils/validators.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().loginWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AuthHeader(
                title: context.l10n.welcomeBack,
                subtitle: context.l10n.loginSubtitle,
              ),
              const SizedBox(height: AppSizes.gap36),
              CustomTextField(
                controller: _emailController,
                label: context.l10n.email,
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => Validators.email(value, context.l10n),
              ),
              const SizedBox(height: AppSizes.paddingMedium),
              CustomTextField(
                controller: _passwordController,
                label: context.l10n.password,
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                validator: (value) => Validators.required(value, context.l10n),
              ),
              const SizedBox(height: AppSizes.gap28),
              CustomPrimaryButton(
                text: context.l10n.login,
                isLoading: isLoading,
                onPressed: _onLoginPressed,
              ),
              const SizedBox(height: AppSizes.gap18),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.gap12,
                    ),
                    child: Text(
                      context.l10n.orDivider,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.45),
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: AppSizes.gap18),
              CustomSocialButton(
                label: context.l10n.continueWithGoogle,
                icon: Icons.g_mobiledata,
                isLoading: isLoading,
                onPressed: () => context.read<AuthCubit>().signInWithGoogle(),
              ),
              const SizedBox(height: AppSizes.gap20),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.register);
                },
                child: Text.rich(
                  TextSpan(
                    text: context.l10n.noAccount,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 14,
                    ),
                    children: [
                      TextSpan(
                        text: context.l10n.createAccountNow,
                        style: const TextStyle(
                          color: Color(0xFF9F7BFF),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
