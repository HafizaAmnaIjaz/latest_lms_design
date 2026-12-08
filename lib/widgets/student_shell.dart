import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/core/routes/app_routes.dart';
import 'package:lms_design/providers/brand_theme_provider.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:provider/provider.dart';

/// Maps a drawer/navigation panel label to its named route.
String? routeForStudentPanel(String panel) => switch (panel) {
  'Overview' => AppRoutes.dashboard,
  'My courses' => AppRoutes.myCourses,
  'Explore courses' => AppRoutes.explore,
  'Course progress' => AppRoutes.courseProgress,
  'Assignments' => AppRoutes.assignments,
  'Attempt quizzes' => AppRoutes.quizzes,
  'Assessment test' => AppRoutes.assessments,
  'Flashcards' => AppRoutes.flashcards,
  'Course timings' => AppRoutes.courseTimings,
  'Attendance' => AppRoutes.attendance,
  'Results' => AppRoutes.results,
  'Fee details' => AppRoutes.feeDetail,
  'Student’s attachments' => AppRoutes.attachments,
  'Feedback' || 'Student feedback' => AppRoutes.feedback,
  'Trainer feedback' => AppRoutes.feedback,
  'My profile' => AppRoutes.profile,
  _ => null,
};

/// Global student navigation handler that preserves the dashboard root and
/// synchronizes drawer, bottom navigation, and back navigation across screens.
void studentNavigate(
  BuildContext context,
  String panel, {
  ModuleRouteArgs? args,
}) {
  final nav = Navigator.of(context);

  if (panel == 'Overview') {
    nav.popUntil((r) => r.isFirst);
    return;
  }

  if (panel == 'Log out') {
    _confirmLogout(context);
    return;
  }

  final routeName = routeForStudentPanel(panel);
  if (routeName == null) return;

  final routeArgs = panel == 'Trainer feedback'
      ? ModuleRouteArgs(
          courseId: args?.courseId,
          studentId: args?.studentId ?? 'HX-0174',
          initialTabIndex: 1,
        )
      : args;

  // Keep Dashboard at stack root so back navigation always returns safely.
  nav.pushNamedAndRemoveUntil(
    routeName,
    (r) => r.isFirst,
    arguments: routeArgs,
  );
}

Future<void> _confirmLogout(BuildContext context) async {
  final p = context.p;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final dp = ctx.p;
      return AlertDialog(
        backgroundColor: dp.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: dp.border),
        ),
        title: Text('Log out?', style: dp.style(19, w: FontWeight.w700)),
        content: Text(
          'Are you sure you want to leave your student learning space?',
          style: dp.style(13.5, color: dp.muted, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Stay'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: p.buttonPrimary,
              minimumSize: const Size(0, 40),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: const Text('Log out'),
          ),
        ],
      );
    },
  );
  if (confirmed == true && context.mounted) {
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.welcome, (r) => false);
  }
}

/// Shared student workspace shell with global [StudentDrawer], top bar,
/// theme switcher, [StudentBottomNav], and ambient background.
class StudentShell extends StatefulWidget {
  const StudentShell({
    super.key,
    required this.title,
    required this.activePanel,
    required this.body,
    this.bottomIndex = 4,
    this.actions = const [],
    this.onNavigate,
    this.showBackButton = false,
  });

  final String title;

  /// Panel label highlighted in [StudentDrawer].
  final String activePanel;
  final Widget body;

  /// 0 Home, 1 Courses, 2 Tasks, 3 Progress, 4 More.
  final int bottomIndex;

  /// Extra widgets shown after the theme button in the top bar.
  final List<Widget> actions;

  /// Optional override used by [StudentDashboardScreen] custom callbacks.
  final ValueChanged<String>? onNavigate;

  /// Shows a back button in addition to the drawer menu when inside nested screens.
  final bool showBackButton;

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
    final canPop = Navigator.of(context).canPop();

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: p.bg,
      drawer: StudentDrawer(
        activePanel: widget.activePanel,
        onSelectPanel: (panel) {
          Navigator.of(context).pop();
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
                  if (widget.showBackButton && canPop) ...[
                    TopIconBtn(
                      icon: Icons.chevron_left_rounded,
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 8),
                  ],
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
    const items = [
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
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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

    const groups = [
      (
        '',
        [
          ('Overview', Icons.home_outlined),
          ('My courses', Icons.menu_book_outlined),
          ('Explore courses', Icons.explore_outlined),
          ('Course progress', Icons.bar_chart_rounded),
        ],
      ),
      (
        'LEARNING TOOLS',
        [
          ('Assignments', Icons.assignment_outlined),
          ('Attempt quizzes', Icons.help_outline_rounded),
          ('Assessment test', Icons.quiz_outlined),
          ('Flashcards', Icons.style_outlined),
        ],
      ),
      (
        'STUDENT SERVICES',
        [
          ('Course timings', Icons.calendar_today_outlined),
          ('Attendance', Icons.check_circle_outline_rounded),
          ('Results', Icons.emoji_events_outlined),
          ('Fee details', Icons.account_balance_wallet_outlined),
          ('Student’s attachments', Icons.folder_outlined),
          ('Feedback', Icons.rate_review_outlined),
          ('My profile', Icons.person_outline_rounded),
          ('Log out', Icons.logout_rounded),
        ],
      ),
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
            const SizedBox(height: 10),
            for (final group in groups) ...[
              if (group.$1.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                  child: Text(
                    group.$1,
                    style: p.style(
                      9.5,
                      w: FontWeight.w700,
                      color: navInk.withAlpha(140),
                      spacing: 1.0,
                    ),
                  ),
                ),
              ...group.$2.map((item) {
                final selected = item.$1 == activePanel;
                return Container(
                  margin: const EdgeInsets.only(bottom: 3),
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
                        13.5,
                        w: selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? activeInk : navInk,
                      ),
                    ),
                    onTap: () => onSelectPanel(item.$1),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}
