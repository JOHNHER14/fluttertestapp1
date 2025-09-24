import 'package:flutter/material.dart';
import '../../../core/router/app_router.dart';
import '../../widgets/common/app_bar_widget.dart';

/// About screen with app information
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBarWidget(
        title: 'About',
        showBackButton: true,
        onBackPressed: () => AppRouter.goHome(context),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.flutter_dash,
                    size: 80,
                    color: theme.primaryColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Flutter Expandable App',
                    style: theme.textTheme.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Version 1.0.0',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About This App',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'This is a simple, expandable Flutter web application designed to demonstrate best practices and WCAG 2.2 Level AA compliance. The app is built with a modular architecture that makes it easy to add new features and scale.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Features:',
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    ...[
                      '• Responsive design for web, mobile, and desktop',
                      '• Dark/Light theme support',
                      '• Modular architecture for easy expansion',
                      '• WCAG 2.2 Level AA accessibility compliance',
                      '• Firebase-ready deployment configuration',
                      '• State management with Provider',
                      '• Modern routing with GoRouter',
                    ].map((feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        feature,
                        style: theme.textTheme.bodyMedium,
                      ),
                    )),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Accessibility',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'This application follows WCAG 2.2 Level AA guidelines:',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    ...[
                      '• Proper color contrast ratios (4.5:1 minimum)',
                      '• Keyboard navigation support',
                      '• Screen reader compatibility',
                      '• Touch target minimum size (44x44 dp)',
                      '• Clear focus indicators',
                      '• Semantic HTML structure for web',
                    ].map((feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        feature,
                        style: theme.textTheme.bodyMedium,
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
