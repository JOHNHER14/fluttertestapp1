import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/app_state_provider.dart';

/// Welcome card widget displaying the main "Hello World" message
class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = context.watch<AppStateProvider>();
    
    return Card(
      elevation: 4,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.waving_hand,
              size: 48,
              color: theme.primaryColor,
              semanticLabel: 'Waving hand greeting icon',
            ),
            const SizedBox(height: 16),
            Text(
              'Hello World! 👋',
              style: theme.textTheme.displayMedium?.copyWith(
                color: theme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              semanticsLabel: 'Hello World greeting',
            ),
            const SizedBox(height: 12),
            Text(
              'Welcome to your expandable Flutter web app!',
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Hello, ${appState.currentUser}! This app is built with modern Flutter '
              'practices and is ready to be expanded with new features. '
              'It follows WCAG 2.2 Level AA accessibility guidelines and can be '
              'deployed to Firebase or any web hosting platform.',
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Demo of state management
                    appState.performAsyncOperation();
                  },
                  icon: appState.isLoading 
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Icon(Icons.rocket_launch),
                  label: Text(appState.isLoading ? 'Loading...' : 'Try Me!'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    appState.toggleTheme();
                  },
                  icon: Icon(
                    appState.themeMode == ThemeMode.light
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                  label: Text(
                    appState.themeMode == ThemeMode.light
                        ? 'Dark Mode'
                        : 'Light Mode',
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
            if (appState.errorMessage != null) ..[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: theme.colorScheme.onErrorContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        appState.errorMessage!,
                        style: TextStyle(
                          color: theme.colorScheme.onErrorContainer,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: appState.clearError,
                      icon: Icon(
                        Icons.close,
                        color: theme.colorScheme.onErrorContainer,
                      ),
                      tooltip: 'Dismiss error',
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
