import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/model/course_model.dart';

/// Public / Explore course card matching `app-explore.html` & `app-public.css`.
class PublicCourseCard extends StatelessWidget {
  const PublicCourseCard({
    super.key,
    required this.course,
    required this.onTap,
    this.showEnrolledBadge = false,
  });

  final CourseModel course;
  final VoidCallback onTap;
  final bool showEnrolledBadge;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final buttonFg = p.buttonPrimary.computeLuminance() > 0.5
        ? const Color(0xFF1A1A1A)
        : Colors.white;

    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          decoration: p.card(radius: 18, shadow: true),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 16:9 visual cover driven by AppPalette gradient
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color.alphaBlend(p.primary.withAlpha(36), p.tile),
                        Color.alphaBlend(p.accent.withAlpha(44), p.primarySoft),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: p.surface.withAlpha(220),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: p.border),
                          ),
                          child: Icon(
                            course.coverIcon,
                            size: 32,
                            color: p.primary,
                          ),
                        ),
                      ),
                      if (showEnrolledBadge && course.enrolled)
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: p.surface,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: p.border),
                            ),
                            child: Text(
                              'Enrolled',
                              style: p.style(
                                11,
                                w: FontWeight.w600,
                                color: p.primary,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        right: 12,
                        bottom: 12,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: p.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: p.border),
                          ),
                          child: Icon(
                            Icons.north_east_rounded,
                            size: 17,
                            color: p.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.category,
                      style: p.style(11, w: FontWeight.w500, color: p.muted),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      course.name,
                      style: p.style(20, w: FontWeight.w700, spacing: -0.4),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: p.primarySoft,
                          child: Text(
                            course.trainerInitials,
                            style: p.style(
                              12,
                              w: FontWeight.w700,
                              color: p.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'COURSE TRAINER',
                                style: p.style(
                                  9.5,
                                  w: FontWeight.w600,
                                  color: p.muted,
                                  spacing: 0.6,
                                ),
                              ),
                              Text(
                                course.trainer,
                                style: p.style(13, w: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          course.duration,
                          style: p.style(12, color: p.muted),
                        ),
                        Text(
                          '${course.modules.length} modules',
                          style: p.style(12, color: p.muted),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Divider(height: 1, color: p.border),
                    const SizedBox(height: 13),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course.enrolled
                                  ? 'ALREADY ENROLLED'
                                  : 'COURSE DETAILS',
                              style: p.style(
                                9.5,
                                w: FontWeight.w600,
                                color: p.muted,
                                spacing: 0.6,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'View course',
                              style: p.style(
                                15,
                                w: FontWeight.w600,
                                color: p.buttonText,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: p.buttonPrimary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                            color: buttonFg,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Enrolled student course card shared between `StudentDashboardScreen` & `StudentCoursesScreen`.
class EnrolledCourseCard extends StatelessWidget {
  const EnrolledCourseCard({
    super.key,
    required this.course,
    required this.onTap,
    this.width,
  });

  final CourseModel course;
  final VoidCallback onTap;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final buttonFg = p.buttonPrimary.computeLuminance() > 0.5
        ? const Color(0xFF1A1A1A)
        : Colors.white;
    final pct = course.progressPercent;
    final isDone = course.completedLessons >= course.totalLessons;
    final isStarted = course.completedLessons > 0;

    final statusColor = isDone
        ? StatusColors.success
        : isStarted
        ? p.primary
        : p.muted;

    final actionEyebrow = isDone
        ? 'KEEP YOUR SKILLS SHARP'
        : isStarted
        ? 'PICK UP WHERE YOU LEFT OFF'
        : 'YOUR NEXT CHAPTER';
    final actionLabel = isDone
        ? 'Revisit your lessons'
        : isStarted
        ? 'Resume lesson'
        : 'Begin your journey';

    return SizedBox(
      width: width,
      child: Material(
        color: p.surface,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            decoration: p.card(radius: 20, shadow: true),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 132,
                  width: double.infinity,
                  child: Container(
                    decoration: BoxDecoration(gradient: p.gradient),
                    padding: const EdgeInsets.all(14),
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Icon(
                            course.coverIcon,
                            size: 46,
                            color: p.onPrimary.withAlpha(220),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: p.surface,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              course.statusLabel,
                              style: p.style(
                                11,
                                w: FontWeight.w600,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: p.surface.withAlpha(230),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.north_east_rounded,
                              size: 16,
                              color: p.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.category.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: p.style(
                          10,
                          w: FontWeight.w600,
                          color: p.primary,
                          spacing: 0.7,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        course.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: p.style(18, w: FontWeight.w700, spacing: -0.3),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: p.primarySoft,
                            child: Text(
                              course.trainerInitials,
                              style: p.style(
                                11,
                                w: FontWeight.w700,
                                color: p.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 9),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'YOUR TRAINER',
                                  style: p.style(
                                    9,
                                    w: FontWeight.w600,
                                    color: p.muted,
                                    spacing: 0.5,
                                  ),
                                ),
                                Text(
                                  course.trainer,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: p.style(12.5, w: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${course.totalLessons} lessons',
                            style: p.style(11.5, color: p.muted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '$pct% ',
                                  style: p.style(13, w: FontWeight.w700),
                                ),
                                TextSpan(
                                  text: 'complete',
                                  style: p.style(12, color: p.muted),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${course.completedLessons} / ${course.totalLessons}',
                            style: p.style(12, color: p.muted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: (pct / 100).clamp(0.0, 1.0),
                          minHeight: 7,
                          backgroundColor: p.chip,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isDone ? StatusColors.success : p.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: p.primarySoft,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: p.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    actionEyebrow,
                                    style: p.style(
                                      9,
                                      w: FontWeight.w600,
                                      color: p.muted,
                                      spacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    actionLabel,
                                    style: p.style(
                                      13.5,
                                      w: FontWeight.w600,
                                      color: p.buttonText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: p.buttonPrimary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.play_arrow_rounded,
                                size: 20,
                                color: buttonFg,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
