// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:flutter_expandable_app/main.dart';
import 'package:flutter_expandable_app/core/providers/app_state_provider.dart';

void main() {
  group('Flutter Expandable App Tests', () {
    testWidgets('App starts and shows Hello World message', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());
      
      // Wait for the app to settle
      await tester.pumpAndSettle();

      // Verify that the Hello World message is displayed
      expect(find.text('Hello World! 👋'), findsOneWidget);
      expect(find.text('Welcome to your expandable Flutter web app!'), findsOneWidget);
    });

    testWidgets('Theme toggle button works', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Find and tap the theme toggle button
      final themeButton = find.byIcon(Icons.dark_mode);
      expect(themeButton, findsOneWidget);
      
      await tester.tap(themeButton);
      await tester.pumpAndSettle();

      // After tapping, the icon should change to light mode
      expect(find.byIcon(Icons.light_mode), findsOneWidget);
    });

    testWidgets('Try Me button triggers loading state', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Find and tap the "Try Me!" button
      final tryMeButton = find.text('Try Me!');
      expect(tryMeButton, findsOneWidget);
      
      await tester.tap(tryMeButton);
      await tester.pump(); // Don't wait for settling to see loading state

      // Should show loading text
      expect(find.text('Loading...'), findsOneWidget);
    });

    testWidgets('Navigation to About screen works', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Find and tap the info button in app bar
      final infoButton = find.byIcon(Icons.info_outline);
      expect(infoButton, findsOneWidget);
      
      await tester.tap(infoButton);
      await tester.pumpAndSettle();

      // Should navigate to About screen
      expect(find.text('About This App'), findsOneWidget);
      expect(find.text('Flutter Expandable App'), findsAtLeastNWidgets(1));
    });
  });

  group('AppStateProvider Tests', () {
    test('Initial state is correct', () {
      final provider = AppStateProvider();
      
      expect(provider.themeMode, ThemeMode.system);
      expect(provider.currentUser, 'Guest');
      expect(provider.isLoading, false);
      expect(provider.errorMessage, null);
    });

    test('Theme toggle works correctly', () {
      final provider = AppStateProvider();
      
      // Initial state should be system
      expect(provider.themeMode, ThemeMode.system);
      
      // First toggle should go to light (or dark depending on implementation)
      provider.toggleTheme();
      expect(provider.themeMode, isNot(ThemeMode.system));
      
      // Second toggle should switch to the other mode
      final firstToggleMode = provider.themeMode;
      provider.toggleTheme();
      expect(provider.themeMode, isNot(firstToggleMode));
    });

    test('Error handling works', () {
      final provider = AppStateProvider();
      
      const errorMessage = 'Test error';
      provider.setError(errorMessage);
      
      expect(provider.errorMessage, errorMessage);
      
      provider.clearError();
      expect(provider.errorMessage, null);
    });

    test('Loading state management works', () {
      final provider = AppStateProvider();
      
      expect(provider.isLoading, false);
      
      provider.setLoading(true);
      expect(provider.isLoading, true);
      
      provider.setLoading(false);
      expect(provider.isLoading, false);
    });
  });
}
