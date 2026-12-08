import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/model/brand_color_model.dart';
import 'package:lms_design/services/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/theme_service.dart';

class BrandThemeProvider extends ChangeNotifier {
  static const _cacheKey = 'brand_colors';
  static const _darkModeKey = 'brand_theme_dark_mode';

  final ThemeService _service = ThemeService();
  BrandColors _colors = BrandColors.defaults;
  bool _loading = false;
  ThemeMode _themeMode = ThemeMode.light;

  BrandColors get colors => _colors;
  bool get isLoading => _loading;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  Future<void> loadTheme() async {
    _loading = true;

    // 1. Pehle cache se lagao (screen flash na ho)
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_cacheKey);
      if (cached != null) {
        _colors = BrandColors.fromJson(jsonDecode(cached));
      }
      final savedDark = prefs.getBool(_darkModeKey);
      if (savedDark != null) {
        _themeMode = savedDark ? ThemeMode.dark : ThemeMode.light;
      }
      notifyListeners();
    } catch (_) {}

    // 2. Phir API se naya theme lao
    try {
      final fresh = await _service.fetchColors();
      if (fresh != null) {
        _colors = fresh;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_cacheKey, jsonEncode(fresh.toJson()));
      }
    } catch (e) {
      debugPrint('Theme load failed: $e');
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_darkModeKey, _themeMode == ThemeMode.dark);
    } catch (_) {}
  }

  ThemeData get themeData {
    final c = _colors;
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: c.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: c.primary,
        primary: c.primary,
        secondary: c.accent,
        surface: c.background,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.primary,
        foregroundColor: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.buttonPrimary,
          foregroundColor: Colors
              .white, // buttonPrimary aur buttonText same hain, isliye white
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.buttonSecondary,
          foregroundColor: c.buttonSecondaryText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.buttonText,
          side: BorderSide(color: c.buttonText),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: c.buttonText),
      ),
    );
  }

  ThemeData get lightTheme =>
      AppTheme.fromPalette(AppPalette.fromBrand(_colors));

  ThemeData get darkTheme =>
      AppTheme.fromPalette(AppPalette.fromBrand(_colors, dark: true));
}
