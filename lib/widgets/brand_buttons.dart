import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';

class BrandPrimaryButton extends StatelessWidget {
  const BrandPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIcon,
    this.isLoading = false,
    this.pill = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;
  final bool isLoading;
  final bool pill;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final fg = p.buttonPrimary.computeLuminance() > 0.5
        ? const Color(0xFF1A1A1A)
        : Colors.white;

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: p.buttonPrimary,
          foregroundColor: fg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(pill ? 999 : 11),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: fg,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: p.style(14, w: FontWeight.w600, color: fg),
                    ),
                  ),
                  if (trailingIcon != null) ...[
                    const SizedBox(width: 8),
                    Icon(trailingIcon, size: 18, color: fg),
                  ],
                ],
              ),
      ),
    );
  }
}

class BrandSecondaryButton extends StatelessWidget {
  const BrandSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIcon,
    this.pill = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;
  final bool pill;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: p.buttonSecondary,
          foregroundColor: p.buttonSecondaryText,
          elevation: 0,
          side: BorderSide(color: p.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(pill ? 999 : 11),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: p.style(
                  14,
                  w: FontWeight.w600,
                  color: p.buttonSecondaryText,
                ),
              ),
            ),
            if (trailingIcon != null) ...[
              const SizedBox(width: 8),
              Icon(trailingIcon, size: 18, color: p.buttonSecondaryText),
            ],
          ],
        ),
      ),
    );
  }
}

class BrandTextLink extends StatelessWidget {
  const BrandTextLink({
    super.key,
    required this.label,
    required this.onTap,
    this.trailingIcon,
    this.fontSize = 13,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? trailingIcon;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: p.style(fontSize, w: FontWeight.w600, color: p.buttonText),
            ),
            if (trailingIcon != null) ...[
              const SizedBox(width: 5),
              Icon(trailingIcon, size: 16, color: p.buttonText),
            ],
          ],
        ),
      ),
    );
  }
}
