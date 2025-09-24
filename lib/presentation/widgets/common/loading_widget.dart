import 'package:flutter/material.dart';

/// Reusable loading widget with accessibility support
class LoadingWidget extends StatelessWidget {
  final String message;
  final double? size;
  
  const LoadingWidget({
    super.key,
    this.message = 'Loading...',
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: size ?? 50,
            height: size ?? 50,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.primaryColor,
              ),
              // WCAG: Semantic label for screen readers
              semanticsLabel: 'Loading content',
            ),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: theme.textTheme.bodyLarge,
            textAlign: TextAlign.center,
            // WCAG: Ensure message is announced to screen readers
            semanticsLabel: message,
          ),
        ],
      ),
    );
  }
}

/// Inline loading widget for buttons or smaller spaces
class InlineLoadingWidget extends StatelessWidget {
  final double size;
  final Color? color;
  
  const InlineLoadingWidget({
    super.key,
    this.size = 20,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? Theme.of(context).primaryColor,
        ),
      ),
    );
  }
}
