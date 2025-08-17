import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/constant/keys.dart';
import 'package:whats_app_clone/core/helper/service/shared_preferences_helper.dart';

class ThemeService {
  // Static theme state
  static bool isDarkTheme = false;

  static late ThemeData lightTheme;
  static late ThemeData darkTheme;

  // Initialize on app start
  static Future<void> init({
    required ThemeData light,
    required ThemeData dark,
  }) async {
    lightTheme = light;
    darkTheme = dark;

    // Load saved theme from SharedPreferences
    isDarkTheme = await SharedPreferencesClass.getDate(key: Keys.isDarkTheme) ?? false;
  }

  // Toggle theme and persist it
  static Future<bool> toggleTheme() async {
    isDarkTheme = !isDarkTheme;
    await SharedPreferencesClass.setDate(
      key: Keys.isDarkTheme,
      value: isDarkTheme,
    );
    return isDarkTheme;
  }

  // Get current theme
  static ThemeData get currentTheme =>
      isDarkTheme ? darkTheme : lightTheme;
}
