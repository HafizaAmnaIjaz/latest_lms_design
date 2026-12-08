import 'package:flutter/material.dart';
import 'package:lms_design/model/brand_color_model.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.bg,
    required this.surface,
    required this.border,
    required this.text,
    required this.muted,
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.tile,
    required this.chip,
    required this.nav,
    required this.info,
    required this.warning,
    required this.textSecondary,
    required this.isDark,
    required this.active,
    required this.buttonPrimary,
    required this.buttonSecondary,
    required this.buttonSecondaryText,
    required this.buttonText,
  });

  final Color bg, surface, border, text, muted;
  final Color primary, onPrimary, accent, tile, chip, nav;
  final Color info, warning, textSecondary;
  final bool isDark;
  final Color active, buttonPrimary, buttonSecondary;
  final Color buttonSecondaryText, buttonText;

  /// Sab kuch API ke colours se banta hai
  factory AppPalette.fromBrand(BrandColors c, {bool dark = false}) {
    Color on(Color bg) =>
        bg.computeLuminance() > 0.5 ? const Color(0xFF1A1A1A) : Colors.white;

    if (!dark) {
      final text = Color.lerp(c.active, Colors.black, 0.6)!;
      final surface = Color.lerp(c.background, Colors.white, 0.7)!;
      return AppPalette(
        bg: c.background,
        surface: surface,
        border: Color.lerp(c.category, c.background, 0.5)!,
        text: text,
        muted: Color.lerp(text, c.background, 0.45)!,
        primary: c.primary,
        onPrimary: on(c.primary),
        accent: c.accent,
        tile: c.category,
        chip: Color.lerp(c.category, c.background, 0.5)!,
        nav: c.menu,
        info: c.accent,
        warning: c.accent,
        textSecondary: Color.lerp(text, c.background, 0.45)!,
        isDark: false,
        active: c.active,
        buttonPrimary: c.buttonPrimary,
        buttonSecondary: c.buttonSecondary,
        buttonSecondaryText: c.buttonSecondaryText,
        buttonText: c.buttonText,
      );
    }

    final bg = Color.lerp(c.active, Colors.black, 0.8)!;
    final surface = Color.lerp(c.active, Colors.black, 0.65)!;
    final text = Color.lerp(c.category, Colors.white, 0.6)!;
    return AppPalette(
      bg: bg,
      surface: surface,
      border: Color.lerp(c.active, Colors.white, 0.15)!,
      text: text,
      muted: Color.lerp(text, bg, 0.45)!,
      primary: c.accent,
      onPrimary: on(c.accent),
      accent: c.accent,
      tile: Color.lerp(c.active, Colors.black, 0.45)!,
      chip: Color.lerp(c.active, Colors.black, 0.3)!,
      nav: c.active,
      info: c.accent,
      warning: c.accent,
      textSecondary: Color.lerp(text, bg, 0.45)!,
      isDark: true,
      active: c.primary,
      buttonPrimary: c.accent,
      buttonSecondary: Color.lerp(c.active, Colors.black, 0.45)!,
      buttonSecondaryText: c.accent,
      buttonText: c.accent,
    );
  }

  static final AppPalette light = AppPalette.fromBrand(BrandColors.defaults);
  static final AppPalette dark = AppPalette.fromBrand(
    BrandColors.defaults,
    dark: true,
  );

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      bg: l(bg, other.bg),
      surface: l(surface, other.surface),
      border: l(border, other.border),
      text: l(text, other.text),
      muted: l(muted, other.muted),
      primary: l(primary, other.primary),
      onPrimary: l(onPrimary, other.onPrimary),
      accent: l(accent, other.accent),
      tile: l(tile, other.tile),
      chip: l(chip, other.chip),
      nav: l(nav, other.nav),
      info: l(info, other.info),
      warning: l(warning, other.warning),
      textSecondary: l(textSecondary, other.textSecondary),
      isDark: t < 0.5 ? isDark : other.isDark,
      active: l(active, other.active),
      buttonPrimary: l(buttonPrimary, other.buttonPrimary),
      buttonSecondary: l(buttonSecondary, other.buttonSecondary),
      buttonSecondaryText: l(buttonSecondaryText, other.buttonSecondaryText),
      buttonText: l(buttonText, other.buttonText),
    );
  }
}

// context.p: sirf EK extension
extension PaletteX on BuildContext {
  AppPalette get p => Theme.of(this).extension<AppPalette>()!;
}

extension PaletteExtras on AppPalette {
  Color get surfaceAlt => tile;
  Color get textMuted => muted;

  Color get primarySoft =>
      Color.alphaBlend(primary.withAlpha(isDark ? 56 : 26), surface);

  LinearGradient get gradient => LinearGradient(
    colors: [primary, nav],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  List<BoxShadow> get softShadow => [
    BoxShadow(
      color: Colors.black.withAlpha(isDark ? 60 : 14),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];

  BoxDecoration card({double radius = 22, bool shadow = true}) => BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: border),
    boxShadow: shadow ? softShadow : null,
  );

  TextStyle style(
    double size, {
    FontWeight w = FontWeight.w500,
    Color? color,
    double? height,
    double? spacing,
  }) {
    return TextStyle(
      fontSize: size,
      fontWeight: w,
      color: color ?? text,
      height: height,
      letterSpacing: spacing,
    );
  }
}

class StatusColors {
  StatusColors._();
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);
  static const Color info = Color(0xFF4AA3DF);
}
