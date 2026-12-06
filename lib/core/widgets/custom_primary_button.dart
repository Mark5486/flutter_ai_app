import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/theme/app_theme.dart';

class CustomPrimaryButton extends StatelessWidget {
  const CustomPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        gradient: isLoading ? null : AppTheme.primaryGradient,
        color:
            isLoading
                ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.4)
                : null,
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
        boxShadow: isLoading ? null : AppTheme.softGlow,
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
          ),
        ),
        child:
            isLoading
                ? const SizedBox(
                  height: AppSizes.paddingLarge,
                  width: AppSizes.paddingLarge,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
                : Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
      ),
    );
  }
}
