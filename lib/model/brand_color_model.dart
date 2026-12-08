import 'package:flutter/material.dart';

/// Brand colors returned by `https://lmsapi.hexalabes.com/api/Settings/branding-colors`.
@immutable
class BrandColors {
  const BrandColors({
    required this.primary,
    required this.accent,
    required this.background,
    required this.category,
    required this.menu,
    required this.active,
    required this.buttonPrimary,
    required this.buttonSecondary,
    required this.buttonSecondaryText,
    required this.buttonText,
    this.logoUrl,
    this.menuMode,
    this.pageMode,
  });

  final Color primary;
  final Color accent;
  final Color background;
  final Color category;
  final Color menu;
  final Color active;
  final Color buttonPrimary;
  final Color buttonSecondary;
  final Color buttonSecondaryText;
  final Color buttonText;
  final String? logoUrl;
  final String? menuMode;
  final String? pageMode;

  /// Default Hexalabs Student App brand palette used before the API responds.
  static const BrandColors defaults = BrandColors(
    primary: Color(0xFF0A287C),
    accent: Color(0xFF4DA5D8),
    background: Color(0xFFF6F7FA),
    category: Color(0xFFDCE6F4),
    menu: Color(0xFF0A2870),
    active: Color(0xFF233E7E),
    buttonPrimary: Color(0xFF0A287C),
    buttonSecondary: Color(0xFFEAF1FB),
    buttonSecondaryText: Color(0xFF0A287C),
    buttonText: Color(0xFF0A287C),
  );

  factory BrandColors.fromJson(Map<String, dynamic> json) {
    Color pick(List<String> keys, Color fallback) {
      for (final key in keys) {
        final raw = json[key];
        final parsed = _parseHexColor(raw);
        if (parsed != null) return parsed;
      }
      return fallback;
    }

    final primary = pick(['primary', 'primaryColor', 'brandColor'], defaults.primary);
    final accent = pick(['accent', 'accentColor', 'secondaryColor'], defaults.accent);
    final background = pick(['background', 'backgroundColor', 'canvas'], defaults.background);
    final category = pick(['category', 'categoryColor', 'tileColor'], defaults.category);
    final menu = pick(['menu', 'menuColor', 'sidebarColor', 'navColor'], defaults.menu);
    final active = pick(['active', 'activeColor', 'menuActiveColor'], defaults.active);
    final buttonPrimary = pick(['buttonPrimary', 'button_primary', 'primaryButton'], primary);
    final buttonSecondary = pick(['buttonSecondary', 'button_secondary', 'secondaryButton'], defaults.buttonSecondary);
    final buttonSecondaryText = pick(
      ['buttonSecondaryText', 'button_secondary_text', 'secondaryButtonText'],
      primary,
    );
    final buttonText = pick(['buttonText', 'button_text', 'textButton'], primary);

    return BrandColors(
      primary: primary,
      accent: accent,
      background: background,
      category: category,
      menu: menu,
      active: active,
      buttonPrimary: buttonPrimary,
      buttonSecondary: buttonSecondary,
      buttonSecondaryText: buttonSecondaryText,
      buttonText: buttonText,
      logoUrl: json['logo']?.toString(),
      menuMode: json['menuMode']?.toString(),
      pageMode: json['pageMode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'primary': _toHex(primary),
        'accent': _toHex(accent),
        'background': _toHex(background),
        'category': _toHex(category),
        'menu': _toHex(menu),
        'active': _toHex(active),
        'buttonPrimary': _toHex(buttonPrimary),
        'buttonSecondary': _toHex(buttonSecondary),
        'buttonSecondaryText': _toHex(buttonSecondaryText),
        'buttonText': _toHex(buttonText),
        if (logoUrl != null) 'logo': logoUrl,
        if (menuMode != null) 'menuMode': menuMode,
        if (pageMode != null) 'pageMode': pageMode,
      };

  static Color? _parseHexColor(dynamic value) {
    if (value == null) return null;
    var hex = value.toString().trim();
    if (hex.isEmpty) return null;
    if (hex.startsWith('#')) hex = hex.substring(1);
    if (hex.startsWith('0x') || hex.startsWith('0X')) hex = hex.substring(2);
    if (hex.length == 6) hex = 'FF$hex';
    if (hex.length != 8) return null;
    final parsed = int.tryParse(hex, radix: 16);
    return parsed != null ? Color(parsed) : null;
  }

  static String _toHex(Color color) {
    final argb = color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase();
    return '#${argb.substring(2)}';
  }
}
