import 'package:flutter/material.dart';

/// Renders pairs of widgets in two-column rows whose height adapts naturally
/// to their intrinsic content and system text scale, avoiding RenderFlex
/// bottom overflows caused by fixed-aspect-ratio GridViews.
class ResponsiveTwoColumnGrid extends StatelessWidget {
  const ResponsiveTwoColumnGrid({
    super.key,
    required this.children,
    this.spacing = 10,
    this.runSpacing = 10,
    this.singleColumnBreakpoint = 300,
  });

  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final double singleColumnBreakpoint;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < singleColumnBreakpoint) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (int i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1) SizedBox(height: runSpacing),
              ],
            ],
          );
        }

        final rows = <Widget>[];
        for (int i = 0; i < children.length; i += 2) {
          final hasSecond = i + 1 < children.length;
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: children[i]),
                  SizedBox(width: spacing),
                  Expanded(
                    child: hasSecond
                        ? children[i + 1]
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          );
          if (i + 2 < children.length) {
            rows.add(SizedBox(height: runSpacing));
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}
