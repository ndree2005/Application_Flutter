import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/profile_settings/profile_settings.dart';
import '../presentation/student_dashboard/student_dashboard.dart';
import '../presentation/assignment_submission/assignment_submission.dart';
import '../presentation/course_catalog/course_catalog.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String login = '/login-screen';
  static const String profileSettings = '/profile-settings';
  static const String studentDashboard = '/student-dashboard';
  static const String assignmentSubmission = '/assignment-submission';
  static const String courseCatalog = '/course-catalog';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    profileSettings: (context) => const ProfileSettings(),
    studentDashboard: (context) => const StudentDashboard(),
    assignmentSubmission: (context) => const AssignmentSubmission(),
    courseCatalog: (context) => const CourseCatalog(),
    // TODO: Add your other routes here
  };
}
