import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/data/sample_courses_data.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/providers/brand_theme_provider.dart';
import 'package:lms_design/screens/student_assessments_screen.dart';
import 'package:lms_design/screens/student_assignments_screen.dart';
import 'package:lms_design/screens/student_attendance_screen.dart';
import 'package:lms_design/screens/student_feedback_screen.dart';
import 'package:lms_design/screens/student_fees_screen.dart';
import 'package:lms_design/screens/student_flashcards_screen.dart';
import 'package:lms_design/screens/student_progress_screen.dart';
import 'package:lms_design/screens/student_results_screen.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_course_card.dart';
import 'package:provider/provider.dart';

// TODO: apni in screens ke imports yahan add karein (path apne project ke mutabiq):
// StudentCoursesScreen, StudentAssignmentsScreen, StudentAssessmentsScreen,
// StudentFeedbackScreen, StudentResultsScreen, StudentFlashcardsScreen,
// StudentFeesScreen, StudentProgressScreen, StudentAttendanceScreen, WelcomeScreen

// ─────────────────────────────────────────────────────────────────────────────
// NAVIGATION
// ─────────────────────────────────────────────────────────────────────────────

/// Drawer / bottom nav ka panel naam -> screen.
Widget? _screenFor(String panel) => switch (panel) {
  'Assignments' => const StudentAssignmentsScreen(),
  'Assessment test' => const StudentAssessmentsScreen(),
  'Feedback' => const StudentFeedbackScreen(),
  'Results' => const StudentResultsScreen(),
  'Flashcards' => const StudentFlashcardsScreen(),
  'Fee details' => const StudentFeesScreen(),
  'Course progress' => const StudentProgressScreen(),
  'Attendance' => const StudentAttendanceScreen(),
  _ => null,
};

/// Kisi bhi student screen se panel khol deta hai.
/// Dashboard stack ki pehli route rehta hai, is liye Back wahin wapas jata hai.
void studentNavigate(BuildContext context, String panel) {
  final nav = Navigator.of(context);

  if (panel == 'Overview') {
    nav.popUntil((r) => r.isFirst);
    return;
  }
  if (panel == 'Log out') {
    // nav.pushAndRemoveUntil(
    //   MaterialPageRoute<void>(builder: (_) => const WelcomeScreen(onExploreTap: () {  }, onCreateAccountTap: () {  }, onLoginTap: () {  },)),
    //   (r) => false,
    // );
    return;
  }
  final screen = _screenFor(panel);
  if (screen == null) return;
  nav.pushAndRemoveUntil(
    MaterialPageRoute<void>(builder: (_) => screen),
    (r) => r.isFirst,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// SHELL: drawer + app bar + bottom nav (har student screen isi mein wrap hogi)
// ─────────────────────────────────────────────────────────────────────────────

class StudentShell extends StatefulWidget {
  const StudentShell({
    super.key,
    required this.title,
    required this.activePanel,
    required this.body,
    this.bottomIndex = 4,
    this.actions = const [],
    this.onNavigate,
  });

  final String title;

  /// Drawer mein highlight hone wala panel.
  final String activePanel;
  final Widget body;

  /// 0 Home, 1 Courses, 2 Tasks, 3 Progress, 4 More.
  final int bottomIndex;

  /// App bar mein theme button ke baad ke extra widgets.
  final List<Widget> actions;

  /// Null ho to `studentNavigate` use hota hai.
  final ValueChanged<String>? onNavigate;

  @override
  State<StudentShell> createState() => _StudentShellState();
}

class _StudentShellState extends State<StudentShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _go(String panel) {
    final handler = widget.onNavigate;
    if (handler != null) {
      handler(panel);
    } else {
      studentNavigate(context, panel);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final themeProvider = context.watch<BrandThemeProvider>();

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: p.bg,
      drawer: StudentDrawer(
        activePanel: widget.activePanel,
        onSelectPanel: (panel) {
          Navigator.of(context).pop(); // drawer band
          if (panel == widget.activePanel && panel != 'Log out') return;
          _go(panel);
        },
      ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Container(
          decoration: BoxDecoration(
            color: p.bg,
            border: Border(bottom: BorderSide(color: p.border)),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  TopIconBtn(
                    icon: Icons.menu_rounded,
                    onTap: () => _scaffoldKey.currentState?.openDrawer(),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Workspace  /  ',
                            style: p.style(13, color: p.muted),
                          ),
                          TextSpan(
                            text: widget.title,
                            style: p.style(13.5, w: FontWeight.w700),
                          ),
                        ],
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TopIconBtn(
                    icon: themeProvider.isDarkMode
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                    onTap: themeProvider.toggleTheme,
                  ),
                  for (final a in widget.actions) ...[
                    const SizedBox(width: 8),
                    a,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: StudentBottomNav(
        currentIndex: widget.bottomIndex,
        onTap: (idx) {
          switch (idx) {
            case 0:
              if (widget.bottomIndex != 0) _go('Overview');
            case 1:
              if (widget.bottomIndex != 1) _go('My courses');
            case 2:
              if (widget.bottomIndex != 2) _go('Assignments');
            case 3:
              if (widget.bottomIndex != 3) _go('Course progress');
            case 4:
              _scaffoldKey.currentState?.openDrawer();
          }
        },
      ),
      body: BrandAmbientBackground(child: widget.body),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DASHBOARD SCREEN
// ─────────────────────────────────────────────────────────────────────────────

/// Flutter widget version of `app/screens/student-dashboard-photo.html`.
///
/// Saare callbacks optional hain: na diye to built-in navigation chalti hai.
class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({
    super.key,
    this.onOpenMyCourses,
    this.onOpenExploreCourses,
    this.onOpenAssignments,
    this.onOpenAssessments,
    this.onOpenFeedback,
    this.onOpenResults,
    this.onOpenFlashcards,
    this.onOpenFeeDetails,
    this.onOpenCourseProgress,
    this.onOpenAttendance,
    this.onLogout,
  });

  final VoidCallback? onOpenMyCourses;
  final VoidCallback? onOpenExploreCourses;
  final VoidCallback? onOpenAssignments;
  final VoidCallback? onOpenAssessments;
  final VoidCallback? onOpenFeedback;
  final VoidCallback? onOpenResults;
  final VoidCallback? onOpenFlashcards;
  final VoidCallback? onOpenFeeDetails;
  final VoidCallback? onOpenCourseProgress;
  final VoidCallback? onOpenAttendance;
  final VoidCallback? onLogout;

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  bool _hideNotices = false;

  /// Parent ka callback ho to wo, warna built-in navigation.
  void _navigate(String panel) {
    final VoidCallback? cb = switch (panel) {
      'My courses' => widget.onOpenMyCourses,
      'Explore courses' => widget.onOpenExploreCourses,
      'Assignments' => widget.onOpenAssignments,
      'Assessment test' => widget.onOpenAssessments,
      'Feedback' => widget.onOpenFeedback,
      'Results' => widget.onOpenResults,
      'Flashcards' => widget.onOpenFlashcards,
      'Fee details' => widget.onOpenFeeDetails,
      'Course progress' => widget.onOpenCourseProgress,
      'Attendance' => widget.onOpenAttendance,
      'Log out' => widget.onLogout,
      _ => null,
    };
    if (cb != null) {
      cb();
    } else {
      studentNavigate(context, panel);
    }
  }

  VoidCallback _go(String panel) =>
      () => _navigate(panel);

  void _showInfoSheet(String title, String body) {
    final p = context.p;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final sp = ctx.p;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR LEARNING SPACE',
                style: sp.style(
                  10.5,
                  w: FontWeight.w700,
                  color: sp.primary,
                  spacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(title, style: sp.style(20, w: FontWeight.w700)),
              const SizedBox(height: 10),
              Text(body, style: sp.style(13.5, color: sp.muted, height: 1.6)),
              const SizedBox(height: 18),
              BrandSecondaryButton(
                label: 'Close',
                onPressed: () => Navigator.of(ctx).pop(),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final featuredCourses = SampleCoursesData.enrolledCourses.take(2).toList();

    return StudentShell(
      title: 'Overview',
      activePanel: 'Overview',
      bottomIndex: 0,
      onNavigate: _navigate,
      actions: [
        TopIconBtn(
          icon: Icons.notifications_none_rounded,
          showDot: true,
          onTap: () => _showInfoSheet(
            'Notifications',
            'You have 3 learning updates: IELTS Speaking today at 04:00 PM, Listening assessment on 13 Nov, and Web Development instalment due 03 Dec.',
          ),
        ),
        CircleAvatar(
          radius: 18,
          backgroundColor: p.primary,
          child: Text(
            'KA',
            style: p.style(12, w: FontWeight.w700, color: p.onPrimary),
          ),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        children: [
          // Page heading
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'YOUR LEARNING, IN FOCUS',
                      style: p.style(
                        10.5,
                        w: FontWeight.w700,
                        color: p.primary,
                        spacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Welcome back, Khalid ✦',
                      style: p.style(24, w: FontWeight.w700, spacing: -0.6),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Small steps today. Extraordinary possibilities tomorrow.',
                      style: p.style(13.5, color: p.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () => _showInfoSheet(
                  'Course timings',
                  'Wednesday · IELTS Speaking · 04:00–05:30 PM (Online)\nThursday · Web Development · 02:00–04:00 PM (Lab 01)',
                ),
                icon: Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                  color: p.buttonText,
                ),
                label: const Text('My schedule'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 40),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Brand Gradient Hero Card
          _DashboardHeroCard(
            onResumeTap: _go('My courses'),
            onExploreMyCoursesTap: _go('My courses'),
          ),
          const SizedBox(height: 16),

          // 2x2 Summary Stats Grid
          GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.85,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _StatTile(
                icon: Icons.menu_book_rounded,
                iconColor: p.primary,
                label: 'Enrolled courses',
                value: '04',
                note: 'Keep exploring',
                onTap: _go('My courses'),
              ),
              _StatTile(
                icon: Icons.assignment_outlined,
                iconColor: StatusColors.warning,
                label: 'Pending assignments',
                value: '02',
                note: 'Ready for your ideas',
                onTap: _go('Assignments'),
              ),
              _StatTile(
                icon: Icons.check_circle_outline_rounded,
                iconColor: StatusColors.success,
                label: 'Overall attendance',
                value: '92%',
                note: 'Looking good ↗',
                noteColor: StatusColors.success,
                onTap: _go('Attendance'),
              ),
              _StatTile(
                icon: Icons.bar_chart_rounded,
                iconColor: p.accent,
                label: 'Learning progress',
                value: '68%',
                note: 'Every lesson matters',
                onTap: _go('Course progress'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // My learning journey
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PICK UP WHERE YOU LEFT OFF',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: p.style(
                        10.5,
                        w: FontWeight.w700,
                        color: p.primary,
                        spacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'My learning journey',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: p.style(19, w: FontWeight.w700, spacing: -0.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              BrandTextLink(
                label: 'All courses',
                trailingIcon: Icons.north_east_rounded,
                onTap: _go('My courses'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...featuredCourses.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: EnrolledCourseCard(course: c, onTap: _go('My courses')),
            ),
          ),

          // Up next schedule card
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: p.card(radius: 20, shadow: true),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MAKE ROOM TO GROW',
                          style: p.style(
                            10,
                            w: FontWeight.w700,
                            color: p.primary,
                            spacing: 1.0,
                          ),
                        ),
                        Text('Up next', style: p.style(18, w: FontWeight.w700)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: p.primarySoft,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'WED',
                            style: p.style(
                              9.5,
                              w: FontWeight.w700,
                              color: p.primary,
                            ),
                          ),
                          Text(
                            '11',
                            style: p.style(
                              15,
                              w: FontWeight.w800,
                              color: p.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: p.primarySoft,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: p.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: StatusColors.success.withAlpha(30),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'NEXT CLASS',
                          style: p.style(
                            10,
                            w: FontWeight.w700,
                            color: StatusColors.success,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'IELTS · Speaking practice',
                        style: p.style(16, w: FontWeight.w700),
                      ),
                      Text(
                        'With Ayesha Ahmed',
                        style: p.style(12.5, color: p.muted),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 16,
                            color: p.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '04:00 – 05:30 PM',
                            style: p.style(13, w: FontWeight.w700),
                          ),
                          const SizedBox(width: 8),
                          Text('· Today', style: p.style(12, color: p.muted)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      BrandPrimaryButton(
                        label: 'View class details',
                        trailingIcon: Icons.north_east_rounded,
                        onPressed: () => _showInfoSheet(
                          'IELTS · Speaking practice',
                          'Wednesday, 11 November · 04:00–05:30 PM\nTrainer: Ayesha Ahmed · Batch 04 · Online classroom',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Your shortcuts (all 8 student modules)
          const SizedBox(height: 12),
          Text('Your shortcuts', style: p.style(18, w: FontWeight.w700)),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.6,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _ShortcutTile(
                icon: Icons.assignment_outlined,
                label: 'Assignments',
                onTap: _go('Assignments'),
              ),
              _ShortcutTile(
                icon: Icons.quiz_outlined,
                label: 'Assessments',
                onTap: _go('Assessment test'),
              ),
              _ShortcutTile(
                icon: Icons.style_outlined,
                label: 'Flashcards',
                onTap: _go('Flashcards'),
              ),
              _ShortcutTile(
                icon: Icons.emoji_events_outlined,
                label: 'Results',
                onTap: _go('Results'),
              ),
              _ShortcutTile(
                icon: Icons.account_balance_wallet_outlined,
                label: 'Fee details',
                onTap: _go('Fee details'),
              ),
              _ShortcutTile(
                icon: Icons.bar_chart_rounded,
                label: 'Course progress',
                onTap: _go('Course progress'),
              ),
              _ShortcutTile(
                icon: Icons.check_circle_outline_rounded,
                label: 'Attendance',
                onTap: _go('Attendance'),
              ),
              _ShortcutTile(
                icon: Icons.rate_review_outlined,
                label: 'Feedback',
                onTap: _go('Feedback'),
              ),
            ],
          ),

          // Notice board
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text('Notice board', style: p.style(18, w: FontWeight.w700)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: p.primarySoft,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${SampleCoursesData.notices.length}',
                      style: p.style(11, w: FontWeight.w700, color: p.primary),
                    ),
                  ),
                ],
              ),
              BrandTextLink(
                label: _hideNotices ? 'Show' : 'Hide',
                onTap: () => setState(() => _hideNotices = !_hideNotices),
              ),
            ],
          ),
          if (!_hideNotices) ...[
            const SizedBox(height: 10),
            ...SampleCoursesData.notices.map((n) {
              final toneColor = switch (n.tone) {
                NoticeTone.warning => StatusColors.warning,
                NoticeTone.success => StatusColors.success,
                NoticeTone.accent => p.accent,
                NoticeTone.info => p.primary,
              };
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: p.card(radius: 16, shadow: false),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: toneColor.withAlpha(28),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(n.icon, size: 20, color: toneColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            n.type,
                            style: p.style(
                              9.5,
                              w: FontWeight.w700,
                              color: toneColor,
                              spacing: 0.7,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(n.title, style: p.style(14, w: FontWeight.w600)),
                          Text(n.subtitle, style: p.style(12, color: p.muted)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

class _DashboardHeroCard extends StatelessWidget {
  const _DashboardHeroCard({
    required this.onResumeTap,
    required this.onExploreMyCoursesTap,
  });

  final VoidCallback onResumeTap;
  final VoidCallback onExploreMyCoursesTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: p.gradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: p.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: StatusColors.success,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'YOUR PERSONAL LEARNING SPACE',
                style: p.style(
                  10,
                  w: FontWeight.w700,
                  color: p.onPrimary.withAlpha(220),
                  spacing: 1.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'A little more curious.\nA lot more capable.',
                      style: p.style(
                        21,
                        w: FontWeight.w700,
                        color: p.onPrimary,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Continue your journey and stay on top of your classes.',
                      style: p.style(
                        12.5,
                        color: p.onPrimary.withAlpha(210),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              SizedBox(
                width: 88,
                height: 88,
                child: CustomPaint(
                  painter: _ProgressRingPainter(
                    progress: 0.68,
                    trackColor: p.onPrimary.withAlpha(45),
                    fillColor: p.onPrimary,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '68%',
                          style: p.style(
                            18,
                            w: FontWeight.w800,
                            color: p.onPrimary,
                          ),
                        ),
                        Text(
                          'OVERALL',
                          style: p.style(
                            8.5,
                            w: FontWeight.w600,
                            color: p.onPrimary.withAlpha(200),
                            spacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: onResumeTap,
                icon: Icon(
                  Icons.north_east_rounded,
                  size: 16,
                  color: p.primary,
                ),
                label: Text(
                  'Resume learning',
                  style: p.style(13, w: FontWeight.w700, color: p.primary),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: p.primary,
                  minimumSize: const Size(0, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              TextButton(
                onPressed: onExploreMyCoursesTap,
                child: Text(
                  'Explore my courses →',
                  style: p.style(13, w: FontWeight.w600, color: p.onPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: p.onPrimary.withAlpha(40), height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: p.onPrimary.withAlpha(40),
                child: Text(
                  'K',
                  style: p.style(12, w: FontWeight.w700, color: p.onPrimary),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Khalid',
                      style: p.style(
                        13,
                        w: FontWeight.w700,
                        color: p.onPrimary,
                      ),
                    ),
                    Text(
                      'Student ID · HX-0174 • Main Campus',
                      style: p.style(11, color: p.onPrimary.withAlpha(200)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: StatusColors.success.withAlpha(48),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '● Active',
                  style: p.style(11, w: FontWeight.w600, color: p.onPrimary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  const _ProgressRingPainter({
    required this.progress,
    required this.trackColor,
    required this.fillColor,
  });

  final double progress;
  final Color trackColor;
  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - 10) / 2;
    const stroke = 7.0;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.fillColor != fillColor;
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.note,
    required this.onTap,
    this.noteColor,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String note;
  final Color? noteColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: p.card(radius: 16, shadow: false),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconColor.withAlpha(28),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: p.style(10.5, color: p.muted),
                    ),
                    Text(value, style: p.style(18, w: FontWeight.w800)),
                    Text(
                      note,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: p.style(
                        10,
                        w: FontWeight.w600,
                        color: noteColor ?? p.muted,
                      ),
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

class TopIconBtn extends StatelessWidget {
  const TopIconBtn({
    super.key,
    required this.icon,
    required this.onTap,
    this.showDot = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(11),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: p.border),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icon, size: 19, color: p.muted),
            if (showDot)
              Positioned(
                top: 8,
                right: 9,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: StatusColors.danger,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class StudentBottomNav extends StatelessWidget {
  const StudentBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final items = const [
      (Icons.home_outlined, Icons.home_rounded, 'Home'),
      (Icons.menu_book_outlined, Icons.menu_book_rounded, 'Courses'),
      (Icons.assignment_outlined, Icons.assignment_rounded, 'Tasks'),
      (Icons.bar_chart_outlined, Icons.bar_chart_rounded, 'Progress'),
      (Icons.menu_rounded, Icons.menu_rounded, 'More'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        border: Border(top: BorderSide(color: p.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: List.generate(items.length, (i) {
              final active = currentIndex == i;
              final color = active ? p.primary : p.muted;
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        active ? items[i].$2 : items[i].$1,
                        size: 21,
                        color: color,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        items[i].$3,
                        style: p.style(
                          11,
                          w: active ? FontWeight.w700 : FontWeight.w500,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: p.card(radius: 14, shadow: false),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: p.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: p.style(13, w: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StudentDrawer extends StatelessWidget {
  const StudentDrawer({
    super.key,
    required this.activePanel,
    required this.onSelectPanel,
  });

  final String activePanel;
  final ValueChanged<String> onSelectPanel;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final navInk = p.nav.computeLuminance() > 0.5
        ? const Color(0xFF1A1A1A)
        : Colors.white;
    final activeInk = p.active.computeLuminance() > 0.5
        ? const Color(0xFF1A1A1A)
        : Colors.white;

    final items = const [
      ('Overview', Icons.home_outlined),
      ('My courses', Icons.menu_book_outlined),
      ('Explore courses', Icons.explore_outlined),
      ('Course progress', Icons.bar_chart_rounded),
      ('Assignments', Icons.assignment_outlined),
      ('Assessment test', Icons.quiz_outlined),
      ('Flashcards', Icons.style_outlined),
      ('Attendance', Icons.check_circle_outline_rounded),
      ('Results', Icons.emoji_events_outlined),
      ('Fee details', Icons.account_balance_wallet_outlined),
      ('Feedback', Icons.rate_review_outlined),
      ('Log out', Icons.logout_rounded),
    ];

    return Drawer(
      backgroundColor: p.nav,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: BrandLogoMark(compact: true),
            ),
            const SizedBox(height: 6),
            Text(
              'STUDENT WORKSPACE',
              style: p.style(
                10,
                w: FontWeight.w700,
                color: navInk.withAlpha(170),
                spacing: 1.1,
              ),
            ),
            const SizedBox(height: 14),
            ...items.map((item) {
              final selected = item.$1 == activePanel;
              return Container(
                margin: const EdgeInsets.only(bottom: 4),
                decoration: BoxDecoration(
                  color: selected ? p.active : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  dense: true,
                  leading: Icon(
                    item.$2,
                    size: 20,
                    color: selected ? activeInk : navInk.withAlpha(210),
                  ),
                  title: Text(
                    item.$1,
                    style: p.style(
                      14,
                      w: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? activeInk : navInk,
                    ),
                  ),
                  onTap: () => onSelectPanel(item.$1),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
