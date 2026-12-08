import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';

/// Flutter widget version of `app/screens/app-welcome.html`.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onExploreTap,
    required this.onCreateAccountTap,
    required this.onLoginTap,
  });

  final VoidCallback onExploreTap;
  final VoidCallback onCreateAccountTap;
  final VoidCallback onLoginTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(showLogo: true),
      body: BrandAmbientBackground(
        child: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'A NEW CHAPTER STARTS HERE',
                      style: p.style(
                        11,
                        w: FontWeight.w700,
                        color: p.primary,
                        spacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Your next step.\n',
                            style: p.style(
                              36,
                              w: FontWeight.w700,
                              height: 1.15,
                              spacing: -1.2,
                            ),
                          ),
                          TextSpan(
                            text: 'Your way.',
                            style: p.style(
                              36,
                              w: FontWeight.w700,
                              color: p.primary,
                              height: 1.15,
                              spacing: -1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Find a course, meet your learning goals and build what comes next.',
                      style: p.style(14.5, color: p.muted, height: 1.6),
                    ),
                    const SizedBox(height: 22),
                    _WelcomeHeroVisual(),
                    const SizedBox(height: 22),
                    BrandPrimaryButton(
                      label: 'Explore courses',
                      trailingIcon: Icons.arrow_forward_rounded,
                      onPressed: onExploreTap,
                    ),
                    const SizedBox(height: 10),
                    BrandSecondaryButton(
                      label: 'Create an account',
                      onPressed: onCreateAccountTap,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already a student?',
                          style: p.style(13, color: p.muted),
                        ),
                        BrandTextLink(label: 'Log in', onTap: onLoginTap),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Divider(color: p.border, height: 1),
                    const SizedBox(height: 20),
                    const Row(
                      children: [
                        Expanded(
                          child: _CapabilityTile(
                            icon: Icons.menu_book_outlined,
                            label: 'Explore courses',
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _CapabilityTile(
                            icon: Icons.person_outline_rounded,
                            label: 'Learn with trainers',
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _CapabilityTile(
                            icon: Icons.bar_chart_rounded,
                            label: 'Track your progress',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeHeroVisual extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final p = context.p;

    return Container(
      height: 196,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: p.gradient,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.border),
        boxShadow: p.softShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -28,
            top: -28,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.onPrimary.withAlpha(22),
              ),
            ),
          ),
          Positioned(
            right: 26,
            top: 26,
            child: Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                color: p.onPrimary.withAlpha(28),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: p.onPrimary.withAlpha(55)),
              ),
              child: Icon(
                Icons.auto_stories_rounded,
                size: 38,
                color: p.onPrimary,
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 22,
            right: 120,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'STUDENT LEARNING SPACE',
                  style: p.style(
                    10,
                    w: FontWeight.w700,
                    color: p.onPrimary.withAlpha(210),
                    spacing: 1.0,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Guided courses.\nReal momentum.',
                  style: p.style(
                    20,
                    w: FontWeight.w700,
                    color: p.onPrimary,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 12,
            bottom: 12,
            right: 12,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: p.surface,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: p.border),
                  boxShadow: p.softShadow,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.menu_book_rounded, size: 18, color: p.primary),
                    const SizedBox(width: 9),
                    Flexible(
                      child: Text(
                        'Explore first. Join when you’re ready.',
                        style: p.style(12, w: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CapabilityTile extends StatelessWidget {
  const _CapabilityTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: p.primarySoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: p.border),
          ),
          child: Icon(icon, size: 20, color: p.primary),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: p.style(11.5, w: FontWeight.w500, color: p.muted),
        ),
      ],
    );
  }
}
