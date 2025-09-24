# Flutter Expandable Web App 🚀

A simple, expandable Flutter web application built with modern best practices and WCAG 2.2 Level AA accessibility compliance. This app can be easily extended and deployed to Firebase or any web hosting platform.

## Features ✨

- **Hello World Base**: Simple starting point with greeting message
- **Responsive Design**: Works seamlessly on web, mobile, and desktop
- **Dark/Light Theme**: Built-in theme switching with system preference detection
- **Accessibility**: WCAG 2.2 Level AA compliant with proper contrast ratios and screen reader support
- **Modular Architecture**: Clean separation of concerns for easy expansion
- **State Management**: Provider pattern for scalable state management
- **Modern Routing**: GoRouter for web-friendly navigation
- **Firebase Ready**: Pre-configured for Firebase Hosting deployment
- **PWA Support**: Progressive Web App capabilities

## Project Structure 📁

```
lib/
├── main.dart                 # App entry point
├── core/                     # Core functionality
│   ├── theme/               # App theming
│   ├── providers/           # State management
│   └── router/              # Navigation routing
└── presentation/            # UI layer
    ├── screens/             # App screens
    │   ├── home/           # Home screen
    │   ├── about/          # About screen
    │   └── error/          # Error handling
    └── widgets/             # Reusable widgets
        ├── common/         # Common UI components
        └── home/           # Home-specific widgets
```

## Getting Started 🏃‍♂️

### Prerequisites

- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Firebase CLI (for deployment)

### Installation

1. **Clone or navigate to the project:**
   ```bash
   cd flutter_expandable_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app in development:**
   ```bash
   flutter run -d chrome
   ```

### Building for Production

1. **Build for web:**
   ```bash
   flutter build web --release
   ```

2. **The built files will be in `build/web/`**

## Firebase Deployment 🔥

### Setup

1. **Install Firebase CLI:**
   ```bash
   npm install -g firebase-tools
   ```

2. **Login to Firebase:**
   ```bash
   firebase login
   ```

3. **Initialize Firebase project:**
   ```bash
   firebase init hosting
   ```
   - Select your Firebase project
   - Set public directory to `build/web`
   - Configure as single-page app: Yes
   - Don't overwrite index.html

4. **Update `.firebaserc` with your project ID:**
   ```json
   {
     "projects": {
       "default": "your-actual-firebase-project-id"
     }
   }
   ```

### Deploy

1. **Build and deploy:**
   ```bash
   flutter build web --release
   firebase deploy
   ```

## Accessibility Features ♿

This app follows WCAG 2.2 Level AA guidelines:

- **Color Contrast**: Minimum 4.5:1 ratio for normal text
- **Touch Targets**: Minimum 44x44 dp size for interactive elements
- **Keyboard Navigation**: Full keyboard accessibility
- **Screen Reader Support**: Semantic labels and announcements
- **Focus Management**: Clear focus indicators
- **Responsive Text**: Scales properly with system font size settings

## Expanding the App 🔧

### Adding New Screens

1. Create screen file in `lib/presentation/screens/new_screen/`
2. Add route in `lib/core/router/app_router.dart`
3. Update navigation as needed

### Adding New Widgets

1. Create widget in appropriate `lib/presentation/widgets/` subfolder
2. Follow the existing patterns for accessibility
3. Use the app theme for consistent styling

### Adding State Management

1. Add new providers in `lib/core/providers/`
2. Register in `main.dart` MultiProvider
3. Use Consumer widgets to listen to changes

### Adding New Features

Some ideas for expansion:
- User authentication
- API integration
- Local storage
- Push notifications
- Analytics
- Internationalization
- More interactive components

## Dependencies 📦

### Main Dependencies
- `flutter`: Flutter SDK
- `provider`: State management
- `go_router`: Routing and navigation
- `http`: HTTP requests
- `intl`: Internationalization support

### Dev Dependencies
- `flutter_test`: Testing framework
- `flutter_lints`: Code linting
- `build_runner`: Build automation

## Development Guidelines 📋

### Code Style
- Follow Dart/Flutter conventions
- Use meaningful variable and function names
- Add comments for complex logic
- Maintain accessibility semantics

### File Organization
- Keep files under 600 lines
- Use clear folder structure
- Separate concerns (UI, logic, data)
- Group related functionality

### Testing
```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## Performance Optimization 🚄

- Lazy loading for route screens
- Optimized images and assets
- Tree shaking for smaller bundle size
- Efficient state management
- Proper widget disposal

## Browser Support 🌐

- Chrome (recommended)
- Firefox
- Safari
- Edge
- Mobile browsers

## Contributing 🤝

1. Follow the existing code style
2. Maintain accessibility standards
3. Add tests for new functionality
4. Update documentation as needed

## License 📄

This project is open source and available under the [MIT License](LICENSE).

---

**Happy coding! 🎉**

*Built with ❤️ using Flutter*
