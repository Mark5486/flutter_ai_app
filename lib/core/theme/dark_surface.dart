import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/theme/app_theme.dart';

class DarkSurface extends StatelessWidget {
  const DarkSurface({super.key, required this.child});

  final Widget child;

  static final ThemeData _theme = AppTheme.dark();

  @override
  Widget build(BuildContext context) {
    return Theme(data: _theme, child: child);
  }
}
