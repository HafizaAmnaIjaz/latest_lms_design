import 'package:flutter/material.dart';
import 'package:lms_design/model/course_model.dart';

/// Centralized route names and typed arguments for the Hexalabs LMS app.
class AppRoutes {
  AppRoutes._();

  static const String welcome = '/';
  static const String explore = '/explore';
  static const String courseDetails = '/course-details';
  static const String login = '/login';
  static const String signup = '/signup';

  static const String dashboard = '/student/dashboard';
  static const String myCourses = '/student/courses';
  static const String courseWorkspace = '/student/course-workspace';
  static const String courseProgress = '/student/progress';
  static const String assignments = '/student/assignments';
  static const String assessments = '/student/assessments';
  static const String flashcards = '/student/flashcards';
  static const String quizzes = '/student/quizzes';
  static const String attendance = '/student/attendance';
  static const String results = '/student/results';
  static const String feeDetail = '/student/fees';
  static const String feedback = '/student/feedback';
  static const String courseTimings = '/student/timings';
  static const String attachments = '/student/attachments';
  static const String profile = '/student/profile';
}

/// Optional route arguments passed when navigating into course-scoped modules.
class ModuleRouteArgs {
  const ModuleRouteArgs({
    this.courseId,
    this.studentId = 'HX-0174',
    this.initialTabIndex = 0,
    this.deckId,
    this.testId,
    this.moduleId,
  });

  final String? courseId;
  final String studentId;
  final int initialTabIndex;
  final String? deckId;
  final String? testId;
  final String? moduleId;
}

/// Arguments for opening the Course Workspace screen.
class CourseWorkspaceArgs {
  const CourseWorkspaceArgs({
    required this.course,
    this.initialView = 'lectures',
    this.initialModuleId,
    this.demoMode = false,
  });

  final CourseModel course;
  final String initialView;
  final String? initialModuleId;
  final bool demoMode;
}
