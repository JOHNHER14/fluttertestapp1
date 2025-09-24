import 'package:flutter/material.dart';
import '../../../core/router/app_router.dart';

/// Feature grid showcasing app capabilities and future expansion areas
class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final features = [
      FeatureItem(
        icon: Icons.responsive_layout,
        title: 'Responsive Design',
        description: 'Works on web, mobile, and desktop',
        color: Colors.blue,
        onTap: () => _showFeatureDialog(context, 'Responsive Design', 
            'This app automatically adapts to different screen sizes and platforms.'),
      ),
      FeatureItem(
        icon: Icons.palette,
        title: 'Theme Support',
        description: 'Light and dark themes available',
        color: Colors.purple,
        onTap: () => _showFeatureDialog(context, 'Theme Support', 
            'Switch between light and dark themes with full accessibility support.'),
      ),
      FeatureItem(
        icon: Icons.accessibility,
        title: 'Accessibility',
        description: 'WCAG 2.2 Level AA compliant',
        color: Colors.green,
        onTap: () => _showFeatureDialog(context, 'Accessibility', 
            'Built with screen readers, keyboard navigation, and proper contrast ratios in mind.'),
      ),
      FeatureItem(
        icon: Icons.extension,
        title: 'Expandable',
        description: 'Easy to add new features',
        color: Colors.orange,
        onTap: () => _showFeatureDialog(context, 'Expandable Architecture', 
            'Modular structure makes it simple to add new screens, widgets, and functionality.'),
      ),
      FeatureItem(
        icon: Icons.cloud,
        title: 'Firebase Ready',
        description: 'Deploy to Firebase Hosting',
        color: Colors.red,
        onTap: () => _showFeatureDialog(context, 'Firebase Ready', 
            'Configured for easy deployment to Firebase Hosting and other cloud platforms.'),
      ),
      FeatureItem(
        icon: Icons.info,
        title: 'Learn More',
        description: 'View app information',
        color: Colors.teal,
        onTap: () => AppRouter.goAbout(context),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Features',
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            // Responsive grid based on screen width
            int crossAxisCount;
            if (constraints.maxWidth < 600) {
              crossAxisCount = 1; // Mobile: 1 column
            } else if (constraints.maxWidth < 900) {
              crossAxisCount = 2; // Tablet: 2 columns
            } else {
              crossAxisCount = 3; // Desktop: 3 columns
            }
            
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: 1.2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: features.length,
              itemBuilder: (context, index) {
                return FeatureCard(feature: features[index]);
              },
            );
          },
        ),
      ],
    );
  }

  void _showFeatureDialog(BuildContext context, String title, String description) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(description),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class FeatureItem {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });
}

class FeatureCard extends StatelessWidget {
  final FeatureItem feature;
  
  const FeatureCard({super.key, required this.feature});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: feature.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: feature.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  feature.icon,
                  size: 32,
                  color: feature.color,
                  semanticLabel: '${feature.title} icon',
                ),
              ),
              const SizedBox(height: 12),
              Text(
                feature.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                feature.description,
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
