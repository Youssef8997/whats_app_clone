import 'package:flutter/material.dart';

import 'core/helper/service/shared_preferences_helper.dart';
import 'core/helper/service/theme_service.dart';
import 'core/theme/dark_theme.dart';
import 'core/theme/light_theme.dart';
import 'features/splash/presentation/pages/splash.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesClass.init();
  await ThemeService.init(
    light:lightTheme(),
    dark: darkTheme(),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  static final ValueNotifier<bool> themeNotifier =
  ValueNotifier<bool>(ThemeService.isDarkTheme);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeNotifier,
      builder: (_, isDark, __) {
        return MaterialApp(
          themeAnimationStyle: AnimationStyle(curve: Curves.easeInCubic,duration: const Duration(milliseconds: 600)),
debugShowCheckedModeBanner: false,
          title: 'WhatsApp Clone',
          theme: ThemeService.lightTheme,
          darkTheme: ThemeService.darkTheme,
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          home: const SplashScreen(),
        );
      },
    );
  }
}

