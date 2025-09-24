import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/about/about_screen.dart';
import '../../presentation/screens/error/error_screen.dart';

/// App router configuration using GoRouter for web-friendly navigation
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    errorBuilder: (context, state) => ErrorScreen(
      error: state.error?.toString() ?? 'Unknown error',
    ),
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/about',
        name: 'about',
        builder: (context, state) => const AboutScreen(),
      ),
      // Add more routes here as the app expands
      // GoRoute(
      //   path: '/profile',
      //   name: 'profile',
      //   builder: (context, state) => const ProfileScreen(),
      // ),
      // GoRoute(
      //   path: '/settings',
      //   name: 'settings',
      //   builder: (context, state) => const SettingsScreen(),
      // ),
    ],
  );
  
  /// Navigation helper methods
  static void goHome(BuildContext context) {
    context.go('/');
  }
  
  static void goAbout(BuildContext context) {
    context.go('/about');
  }
  
  /// Push a new route (useful for overlays/modals)
  static void pushRoute(BuildContext context, String route) {
    context.push(route);
  }
  
  /// Replace current route
  static void replaceRoute(BuildContext context, String route) {
    context.pushReplacement(route);
  }
}
