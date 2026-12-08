import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';

/// Soft ambient background driven by [AppPalette.primary] and [AppPalette.accent].
class BrandAmbientBackground extends StatelessWidget {
  const BrandAmbientBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final primaryAlpha = p.isDark ? 42 : 28;
    final accentAlpha = p.isDark ? 48 : 34;

    return ColoredBox(
      color: p.bg,
      child: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            child: Stack(
              children: [
                Positioned(
                  top: -120,
                  left: -90,
                  child: _GlowOrb(
                    size: 320,
                    color: p.primary.withAlpha(primaryAlpha),
                  ),
                ),
                Positioned(
                  bottom: -100,
                  right: -110,
                  child: _GlowOrb(
                    size: 340,
                    color: p.accent.withAlpha(accentAlpha),
                  ),
                ),
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withAlpha(0)],
          stops: const [0.0, 0.72],
        ),
      ),
    );
  }
}
