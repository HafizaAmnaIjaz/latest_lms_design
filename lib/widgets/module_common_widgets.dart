import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/widgets/brand_buttons.dart';

/// Responsive header block shared across student course modules.
class ModulePageHeader extends StatelessWidget {
  const ModulePageHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.eyebrow,
    this.trailing,
  });

  final String? eyebrow;
  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (eyebrow != null && eyebrow!.isNotEmpty) ...[
                Text(
                  eyebrow!,
                  style: p.style(
                    10.5,
                    w: FontWeight.w700,
                    color: p.primary,
                    spacing: 1.1,
                  ),
                ),
                const SizedBox(height: 4),
              ],
              Text(title, style: p.style(26, w: FontWeight.w700, spacing: -0.6)),
              const SizedBox(height: 4),
              Text(subtitle, style: p.style(13.5, color: p.muted, height: 1.45)),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 10), trailing!],
      ],
    );
  }
}

/// Overview metric card that expands naturally inside [ResponsiveTwoColumnGrid].
class ModuleMetricTile extends StatelessWidget {
  const ModuleMetricTile({
    super.key,
    required this.label,
    required this.value,
    this.note,
    this.accent,
    this.onTap,
  });

  final String label;
  final String value;
  final String? note;
  final Color? accent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
      decoration: p.card(radius: 16, shadow: false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: p.style(11.5, color: p.muted, height: 1.25),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(20, w: FontWeight.w800, color: accent ?? p.text),
          ),
          if (note != null && note!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              note!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: p.style(10.5, color: p.muted, height: 1.25),
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: content,
      ),
    );
  }
}

/// Segmented pill tab selector used in Course Progress, Assessments, Fees, Feedback.
class ModuleSegmentedTabs extends StatelessWidget {
  const ModuleSegmentedTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: p.card(radius: 14, shadow: false),
      child: Row(
        children: List.generate(labels.length, (i) {
          final selected = i == selectedIndex;
          return Expanded(
            child: Material(
              color: selected ? p.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: () => onSelected(i),
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 6,
                  ),
                  child: Text(
                    labels[i],
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: p.style(
                      12.5,
                      w: FontWeight.w600,
                      color: selected ? p.onPrimary : p.muted,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Status pill badge.
class ModuleStatusBadge extends StatelessWidget {
  const ModuleStatusBadge({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(28),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: p.style(11, w: FontWeight.w700, color: color),
      ),
    );
  }
}

/// Informational footer card matching the HTML `fee-ledger-note` / `results-information`.
class ModuleInfoNote extends StatelessWidget {
  const ModuleInfoNote({
    super.key,
    required this.title,
    required this.description,
    this.actionLabel,
    this.onActionTap,
    this.icon = Icons.info_outline_rounded,
  });

  final String title;
  final String description;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.primarySoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: p.border),
            ),
            child: Icon(icon, size: 17, color: p.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: p.style(13.5, w: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: p.style(12, color: p.muted, height: 1.5),
                ),
                if (actionLabel != null && onActionTap != null) ...[
                  const SizedBox(height: 6),
                  BrandTextLink(label: actionLabel!, onTap: onActionTap!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Empty search/filter state card.
class ModuleEmptyState extends StatelessWidget {
  const ModuleEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    this.actionLabel = 'Reset filters',
    this.onAction,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: p.card(radius: 18, shadow: false),
      child: Column(
        children: [
          Icon(Icons.search_off_rounded, size: 32, color: p.muted),
          const SizedBox(height: 8),
          Text(title, style: p.style(16, w: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: p.style(12.5, color: p.muted),
          ),
          if (onAction != null) ...[
            const SizedBox(height: 12),
            BrandSecondaryButton(label: actionLabel, onPressed: onAction),
          ],
        ],
      ),
    );
  }
}

/// Error state card with retry button.
class ModuleErrorState extends StatelessWidget {
  const ModuleErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: p.card(radius: 18, shadow: false),
      child: Column(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 34,
            color: StatusColors.danger,
          ),
          const SizedBox(height: 8),
          Text('Unable to load data', style: p.style(16, w: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: p.style(12.5, color: p.muted),
          ),
          const SizedBox(height: 12),
          BrandPrimaryButton(label: 'Try again', onPressed: onRetry),
        ],
      ),
    );
  }
}
