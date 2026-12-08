import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/providers/brand_theme_provider.dart';
import 'package:provider/provider.dart';

/// Shared Hexalabs brand mark used in headers and auth screens.
class BrandLogoMark extends StatelessWidget {
  const BrandLogoMark({
    super.key,
    this.showWordmark = true,
    this.compact = false,
  });

  final bool showWordmark;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final boxSize = compact ? 30.0 : 38.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            gradient: p.gradient,
            borderRadius: BorderRadius.circular(compact ? 9 : 12),
            boxShadow: p.softShadow,
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.hexagon_outlined,
            color: p.onPrimary,
            size: compact ? 18 : 22,
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(width: 10),
          Text(
            'Hexalabs',
            style: p.style(
              compact ? 18 : 22,
              w: FontWeight.w700,
              spacing: -0.5,
            ),
          ),
        ],
      ],
    );
  }
}

/// Top navigation header styled with [AppPalette] (`context.p`).
class BrandPublicHeader extends StatelessWidget implements PreferredSizeWidget {
  const BrandPublicHeader({
    super.key,
    this.title,
    this.showBack = false,
    this.onBack,
    this.actionLabel,
    this.onActionTap,
    this.showLogo = false,
  });

  final String? title;
  final bool showBack;
  final VoidCallback? onBack;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final bool showLogo;

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final themeProvider = context.watch<BrandThemeProvider>();

    return Container(
      decoration: BoxDecoration(
        color: p.bg,
        border: Border(bottom: BorderSide(color: p.border)),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 68,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                if (showBack) ...[
                  _HeaderIconButton(
                    icon: Icons.chevron_left_rounded,
                    tooltip: 'Back',
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                  ),
                  const SizedBox(width: 10),
                ],
                if (showLogo) ...[
                  const BrandLogoMark(compact: true),
                  const Spacer(),
                ] else ...[
                  Expanded(
                    child: Text(
                      title ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: p.style(16, w: FontWeight.w600),
                    ),
                  ),
                ],
                _HeaderIconButton(
                  icon: themeProvider.isDarkMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  tooltip: themeProvider.isDarkMode
                      ? 'Switch to light mode'
                      : 'Switch to dark mode',
                  onTap: themeProvider.toggleTheme,
                ),
                if (actionLabel != null && onActionTap != null) ...[
                  const SizedBox(width: 8),
                  Material(
                    color: p.primarySoft,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      onTap: onActionTap,
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: p.primary.withAlpha(38)),
                        ),
                        child: Text(
                          actionLabel!,
                          style: p.style(
                            13,
                            w: FontWeight.w600,
                            color: p.buttonText,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: p.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: p.border),
            ),
            child: Icon(icon, size: 20, color: p.muted),
          ),
        ),
      ),
    );
  }
}
