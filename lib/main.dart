import 'package:flutter/material.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/providers/brand_theme_provider.dart';
import 'package:lms_design/screens/course_details_screen.dart';
import 'package:lms_design/screens/explore_courses_screen.dart';
import 'package:lms_design/screens/login_screen.dart';
import 'package:lms_design/screens/signup_screen.dart';
import 'package:lms_design/screens/student_assessments_screen.dart';
import 'package:lms_design/screens/student_assignments_screen.dart';
import 'package:lms_design/screens/student_attendance_screen.dart';
import 'package:lms_design/screens/student_courses_screen.dart';
import 'package:lms_design/screens/student_dashboard_screen.dart';
import 'package:lms_design/screens/student_feedback_screen.dart';
import 'package:lms_design/screens/student_fees_screen.dart';
import 'package:lms_design/screens/student_flashcards_screen.dart';
import 'package:lms_design/screens/student_progress_screen.dart';
import 'package:lms_design/screens/student_results_screen.dart';
import 'package:lms_design/screens/welcome_screen.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => BrandThemeProvider()..loadTheme(),
      child: const HexalabsStudentApp(),
    ),
  );
}

class HexalabsStudentApp extends StatelessWidget {
  const HexalabsStudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<BrandThemeProvider>();

    return MaterialApp(
      title: 'Hexalabs Student App',
      debugShowCheckedModeBanner: false,
      theme: theme.lightTheme,
      darkTheme: theme.darkTheme,
      themeMode: theme.themeMode,
      home: const _AppNavigatorShell(),
    );
  }
}

class _AppNavigatorShell extends StatefulWidget {
  const _AppNavigatorShell();

  @override
  State<_AppNavigatorShell> createState() => _AppNavigatorShellState();
}

class _AppNavigatorShellState extends State<_AppNavigatorShell> {
  void _push(BuildContext ctx, Widget screen) {
    Navigator.of(ctx).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  void _openExplore(BuildContext ctx, {bool isLoggedIn = false}) {
    _push(
      ctx,
      ExploreCoursesScreen(
        isLoggedIn: isLoggedIn,
        onLoginTap: () => _openLogin(ctx),
        onSelectCourse: (course) => _openCourseDetails(ctx, course),
      ),
    );
  }

  void _openCourseDetails(BuildContext ctx, CourseModel course) {
    _push(
      ctx,
      CourseDetailsScreen(
        course: course,
        onLoginTap: () => _openLogin(ctx, selectedCourse: course),
        onSignupTap: (c) => _openSignup(ctx, initialCourse: c),
      ),
    );
  }

  void _openLogin(BuildContext ctx, {CourseModel? selectedCourse}) {
    _push(
      ctx,
      LoginScreen(
        selectedCourse: selectedCourse,
        onSignupTap: () => _openSignup(ctx, initialCourse: selectedCourse),
        onWelcomeTap: () =>
            Navigator.of(ctx).popUntil((route) => route.isFirst),
        onLoginSuccess: () {
          Navigator.of(ctx).pushAndRemoveUntil(
            MaterialPageRoute<void>(builder: (_) => _buildDashboard()),
            (route) => false,
          );
        },
      ),
    );
  }

  void _openSignup(BuildContext ctx, {CourseModel? initialCourse}) {
    _push(
      ctx,
      SignupScreen(
        initialCourse: initialCourse,
        onLoginTap: () => _openLogin(ctx, selectedCourse: initialCourse),
        onWelcomeTap: () =>
            Navigator.of(ctx).popUntil((route) => route.isFirst),
        onSignupComplete: (chosenCourse) =>
            _openLogin(ctx, selectedCourse: chosenCourse),
      ),
    );
  }

  Widget _buildDashboard() {
    return Builder(
      builder: (dashCtx) => StudentDashboardScreen(
        onOpenMyCourses: () {
          _push(
            dashCtx,
            StudentCoursesScreen(
              onExploreCoursesTap: () =>
                  _openExplore(dashCtx, isLoggedIn: true),
            ),
          );
        },

        onOpenExploreCourses: () {
          _openExplore(dashCtx, isLoggedIn: true);
        },

        onOpenAssignments: () {
          _push(dashCtx, const StudentAssignmentsScreen());
        },

        onOpenAssessments: () {
          _push(dashCtx, const StudentAssessmentsScreen());
        },

        onOpenFeedback: () {
          _push(dashCtx, const StudentFeedbackScreen());
        },

        onOpenResults: () {
          _push(dashCtx, const StudentResultsScreen());
        },

        onOpenFlashcards: () {
          _push(dashCtx, const StudentFlashcardsScreen());
        },

        onOpenFeeDetails: () {
          _push(dashCtx, const StudentFeesScreen());
        },

        onOpenCourseProgress: () {
          _push(dashCtx, const StudentProgressScreen());
        },

        onOpenAttendance: () {
          _push(dashCtx, const StudentAttendanceScreen());
        },

        onLogout: () {
          Navigator.of(dashCtx).pushAndRemoveUntil(
            MaterialPageRoute<void>(builder: (_) => const _AppNavigatorShell()),
            (route) => false,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WelcomeScreen(
      onExploreTap: () => _openExplore(context),
      onCreateAccountTap: () => _openSignup(context),
      onLoginTap: () => _openLogin(context),
    );
  }
}
