import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/helper/service/theme_service.dart';
import '../../../../main.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: MyApp.themeNotifier,
      builder: (_, isDark, __) {
        return IconButton(
          onPressed: () async {
            bool newTheme = await ThemeService.toggleTheme();
            MyApp.themeNotifier.value = newTheme;
          },
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, anim) => RotationTransition(
              turns: child.key == const ValueKey("dark")
                  ? Tween<double>(begin: 1, end: 0.75).animate(anim)
                  : Tween<double>(begin: 0.75, end: 1).animate(anim),
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: isDark
                ? Icon(
              Icons.dark_mode,
              key: const ValueKey("dark"),
              size: 28,
              color: Colors.yellow.shade600,
            )
                : Icon(
              Icons.light_mode,
              key: const ValueKey("light"),
              size: 28,
              color: Colors.orange.shade600,
            ),
          ),
        );
      },
    );
  }
}
