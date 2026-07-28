import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persisted keys
const String _kThemeModeKey = 'zenmart_theme_mode';

/// Available app-level theme choices exposed to the user in Settings.
enum AppThemeMode { light, dark, system }

extension AppThemeModeX on AppThemeMode {
  ThemeMode get toFlutterThemeMode {
    switch (this) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }

  String get label {
    switch (this) {
      case AppThemeMode.light:
        return 'Light';
      case AppThemeMode.dark:
        return 'Dark';
      case AppThemeMode.system:
        return 'System Default';
    }
  }

  IconData get icon {
    switch (this) {
      case AppThemeMode.light:
        return Icons.light_mode_rounded;
      case AppThemeMode.dark:
        return Icons.dark_mode_rounded;
      case AppThemeMode.system:
        return Icons.settings_suggest_rounded;
    }
  }
}

/// Controls the app's active theme (Light / Dark / System) and persists the
/// user's choice locally via SharedPreferences so it survives app restarts.
class ThemeProvider extends ChangeNotifier {
  ThemeProvider() {
    _loadSavedTheme();
  }

  AppThemeMode _mode = AppThemeMode.system;
  AppThemeMode get mode => _mode;

  ThemeMode get themeMode => _mode.toFlutterThemeMode;

  bool get isLoaded => _loaded;
  bool _loaded = false;

  Future<void> _loadSavedTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_kThemeModeKey);
      if (saved != null) {
        _mode = AppThemeMode.values.firstWhere(
          (e) => e.name == saved,
          orElse: () => AppThemeMode.system,
        );
      }
    } catch (_) {
      // Fall back silently to system default if prefs are unavailable.
    } finally {
      _loaded = true;
      notifyListeners();
    }
  }

  Future<void> setThemeMode(AppThemeMode newMode) async {
    if (_mode == newMode) return;
    _mode = newMode;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kThemeModeKey, newMode.name);
    } catch (_) {
      // Non-fatal: theme still applies for this session even if save fails.
    }
  }

  /// Convenience helper for a simple light/dark toggle button (skips System).
  Future<void> toggleLightDark() async {
    final next =
        _mode == AppThemeMode.dark ? AppThemeMode.light : AppThemeMode.dark;
    await setThemeMode(next);
  }
}
