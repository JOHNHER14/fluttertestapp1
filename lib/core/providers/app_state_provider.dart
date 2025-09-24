import 'package:flutter/material.dart';

/// Central state management for the app
/// This provider will hold global app state and can be easily expanded
class AppStateProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  String _currentUser = 'Guest';
  bool _isLoading = false;
  String? _errorMessage;
  
  // Getters
  ThemeMode get themeMode => _themeMode;
  String get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  
  /// Toggle between light and dark theme
  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light 
        ? ThemeMode.dark 
        : ThemeMode.light;
    notifyListeners();
  }
  
  /// Set theme mode explicitly
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }
  
  /// Update current user (for future authentication features)
  void setCurrentUser(String user) {
    _currentUser = user;
    notifyListeners();
  }
  
  /// Set loading state
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
  
  /// Set error message
  void setError(String? error) {
    _errorMessage = error;
    notifyListeners();
  }
  
  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
  
  /// Simulate an async operation (for future API calls)
  Future<void> performAsyncOperation() async {
    setLoading(true);
    clearError();
    
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Simulate success or failure
      if (DateTime.now().millisecondsSinceEpoch % 2 == 0) {
        // Success - you can add actual logic here later
      } else {
        throw Exception('Simulated error for testing');
      }
    } catch (e) {
      setError(e.toString());
    } finally {
      setLoading(false);
    }
  }
}
