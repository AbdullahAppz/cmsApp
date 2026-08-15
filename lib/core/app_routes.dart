import 'package:flutter/material.dart';
import '../screens/admin_dashboard_screen.dart';
import '../screens/complaint_history_screen.dart';
import '../screens/forget_password_screen.dart';
import '../screens/login_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/staff_dashboard_screen.dart';
import '../screens/student_dashboard_screen.dart';
import '../screens/submit_complaint_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String dashboard = '/student-dashboard';
  static const String submitComplaint = '/submit-complaint';
  static const String complaintHistory = '/complaint-history';
  static const String profile = '/profile';
  static const String adminDashboard = '/admin-dashboard';
  static const String advisorDashboard = '/advisor-dashboard';
  static const String chairmanDashboard = '/chairman-dashboard';
  static const String coordinatorDashboard = '/coordinator-dashboard';

  static Map<String, WidgetBuilder> get routes => {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    signup: (context) => const SignupScreen(),
    forgotPassword: (context) => const ForgotPasswordScreen(),
    dashboard: (context) => const StudentDashboardScreen(),
    submitComplaint: (context) => const SubmitComplaintScreen(),
    complaintHistory: (context) => const ComplaintHistoryScreen(),
    profile: (context) => const ProfileScreen(),
    adminDashboard: (context) => const AdminDashboardScreen(),
    advisorDashboard: (context) => const StaffDashboardScreen(role: 'advisor'),
    chairmanDashboard: (context) => const StaffDashboardScreen(role: 'chairman'),
    coordinatorDashboard: (context) => const StaffDashboardScreen(role: 'coordinator'),
  };

  static String getRouteForRole(String role) {
    switch (role.toLowerCase()) {
      case 'student':
        return dashboard;
      case 'advisor':
        return advisorDashboard;
      case 'chairman':
        return chairmanDashboard;
      case 'coordinator':
        return coordinatorDashboard;
      case 'admin':
        return adminDashboard;
      default:
        return login;
    }
  }
}