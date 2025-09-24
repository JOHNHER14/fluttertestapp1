# Deployment Guide 🚀

This guide walks you through deploying your Flutter Expandable Web App to Firebase Hosting and other platforms.

## Firebase Hosting (Recommended) 🔥

### Prerequisites

1. **Google Account**: You'll need a Google account to use Firebase
2. **Node.js**: Install from [nodejs.org](https://nodejs.org/)
3. **Flutter**: Ensure Flutter is installed and working

### Step-by-Step Deployment

#### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter project name (e.g., "flutter-expandable-app")
4. Choose whether to enable Google Analytics (optional)
5. Click "Create project"

#### 2. Install Firebase CLI

```bash
# Install Firebase CLI globally
npm install -g firebase-tools

# Verify installation
firebase --version
```

#### 3. Login to Firebase

```bash
# Login to your Google account
firebase login

# This will open a browser window for authentication
```

#### 4. Initialize Firebase in Your Project

```bash
# Navigate to your project directory
cd flutter_expandable_app

# Initialize Firebase
firebase init hosting
```

During initialization:
- Select your Firebase project
- Set public directory to: `build/web`
- Configure as single-page app: `Yes`
- Set up automatic builds with GitHub: `No` (for now)
- Don't overwrite `index.html`: `No`

#### 5. Update Project Configuration

Edit `.firebaserc` file and replace with your actual project ID:

```json
{
  "projects": {
    "default": "your-actual-firebase-project-id"
  }
}
```

#### 6. Build and Deploy

```bash
# Build the Flutter web app
flutter build web --release

# Deploy to Firebase
firebase deploy
```

Or use the provided script:

```bash
# On Windows
build_and_deploy.bat

# Or manually
flutter build web --release && firebase deploy
```

#### 7. Access Your App

After deployment, Firebase will provide a URL like:
`https://your-project-id.web.app`

### Custom Domain (Optional)

1. In Firebase Console, go to Hosting
2. Click "Add custom domain"
3. Enter your domain name
4. Follow the DNS configuration instructions

## Other Deployment Options 🌍

### GitHub Pages

1. **Build the app:**
   ```bash
   flutter build web --release --base-href "/repository-name/"
   ```

2. **Create gh-pages branch:**
   ```bash
   git checkout -b gh-pages
   cp -r build/web/* .
   git add .
   git commit -m "Deploy to GitHub Pages"
   git push origin gh-pages
   ```

3. **Enable GitHub Pages in repository settings**

### Netlify

1. **Build the app:**
   ```bash
   flutter build web --release
   ```

2. **Deploy via Netlify CLI:**
   ```bash
   npm install -g netlify-cli
   netlify deploy --prod --dir=build/web
   ```

3. **Or drag and drop `build/web` folder to Netlify dashboard**

### Vercel

1. **Install Vercel CLI:**
   ```bash
   npm install -g vercel
   ```

2. **Build and deploy:**
   ```bash
   flutter build web --release
   cd build/web
   vercel --prod
   ```

### AWS S3 + CloudFront

1. **Create S3 bucket for static hosting**
2. **Build the app:**
   ```bash
   flutter build web --release
   ```
3. **Upload `build/web` contents to S3**
4. **Configure CloudFront distribution**
5. **Set up custom domain with Route 53 (optional)**

## Environment Configuration ⚙️

### Environment Variables

For different environments, you can use build-time constants:

```dart
// lib/core/config/app_config.dart
class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );
  
  static const bool isProduction = bool.fromEnvironment(
    'PRODUCTION',
    defaultValue: false,
  );
}
```

Build with environment variables:

```bash
flutter build web --release --dart-define=API_BASE_URL=https://prod-api.com --dart-define=PRODUCTION=true
```

### Multiple Environments

Create different Firebase projects for different environments:

```bash
# Production
firebase use production-project-id
firebase deploy

# Staging
firebase use staging-project-id
firebase deploy
```

## Performance Optimization 🚄

### Build Optimizations

```bash
# Build with additional optimizations
flutter build web --release --web-renderer html --tree-shake-icons
```

### Caching Strategy

The `firebase.json` includes caching headers:

- **Static assets**: 30 days cache
- **JS/CSS**: 7 days cache
- **Index.html**: No cache (always fresh)

### Bundle Size Analysis

```bash
# Analyze bundle size
flutter build web --release --analyze-size
```

## Monitoring and Analytics 📈

### Firebase Analytics

1. **Enable Analytics in Firebase Console**
2. **Add to your app:**

```yaml
# pubspec.yaml
dependencies:
  firebase_analytics: ^10.8.0
```

```dart
// Track page views
FirebaseAnalytics.instance.logScreenView(
  screenName: 'Home',
  screenClass: 'HomeScreen',
);
```

### Performance Monitoring

```yaml
# pubspec.yaml
dependencies:
  firebase_performance: ^0.9.3
```

## Troubleshooting 🔧

### Common Issues

**1. Flutter not found:**
```bash
# Add Flutter to PATH
export PATH="$PATH:/path/to/flutter/bin"
```

**2. Firebase CLI not found:**
```bash
# Install with npm
npm install -g firebase-tools
```

**3. Build errors:**
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter build web --release
```

**4. Deployment permission errors:**
```bash
# Re-login to Firebase
firebase logout
firebase login
```

### Debugging Production Issues

1. **Check browser console for errors**
2. **Test on different browsers**
3. **Verify Firebase hosting configuration**
4. **Check network requests in DevTools**

### Performance Issues

1. **Enable web renderer optimization:**
   ```bash
   flutter build web --web-renderer canvaskit
   ```

2. **Optimize images and assets**
3. **Use code splitting for large apps**
4. **Monitor Core Web Vitals**

## Continuous Deployment 🔄

### GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Firebase

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.16.0'
      - run: flutter pub get
      - run: flutter build web --release
      - uses: FirebaseExtended/action-hosting-deploy@v0
        with:
          repoToken: '${{ secrets.GITHUB_TOKEN }}'
          firebaseServiceAccount: '${{ secrets.FIREBASE_SERVICE_ACCOUNT }}'
          projectId: your-project-id
```

## Security Considerations 🔒

1. **Use HTTPS**: Firebase Hosting provides SSL by default
2. **Configure CORS**: Set proper CORS headers for APIs
3. **Environment variables**: Never commit sensitive data
4. **Firebase Security Rules**: If using Firestore/Storage

---

**Congratulations! 🎉** Your Flutter web app is now deployed and ready for users!

For more advanced deployment strategies, refer to the [Flutter deployment documentation](https://docs.flutter.dev/deployment/web).
