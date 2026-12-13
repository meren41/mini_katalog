import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Açık / karanlık mod arasında geçiş yapan buton.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    // Theme.of(context) kullanıldığı için tema değişince buton da yenilenir.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: isDark ? 'Açık mod' : 'Karanlık mod',
      onPressed: ThemeController.instance.toggle,
      icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
    );
  }
}
