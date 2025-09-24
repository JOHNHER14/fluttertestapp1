import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/app_state_provider.dart';
import '../../../core/router/app_router.dart';
import '../../widgets/common/app_bar_widget.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/home/welcome_card.dart';
import '../../widgets/home/feature_grid.dart';

/// Home screen - main landing page of the app
/// This screen demonstrates WCAG 2.2 Level AA compliance
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Flutter Expandable App',
        actions: [
          IconButton(
            onPressed: () => AppRouter.goAbout(context),
            icon: const Icon(Icons.info_outline),
            tooltip: 'About this app',
            // WCAG: Minimum touch target size
            iconSize: 24,
          ),
          IconButton(
            onPressed: () {
              context.read<AppStateProvider>().toggleTheme();
            },
            icon: Icon(
              context.watch<AppStateProvider>().themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            tooltip: 'Toggle theme',
            iconSize: 24,
          ),
        ],
      ),
      body: Consumer<AppStateProvider>(
        builder: (context, appState, child) {
          if (appState.isLoading) {
            return const LoadingWidget(message: 'Loading...');
          }

          return const SingleChildScrollView(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WelcomeCard(),
                SizedBox(height: 24),
                FeatureGrid(),
              ],
            ),
          );
        },
      ),
    );
  }
}
