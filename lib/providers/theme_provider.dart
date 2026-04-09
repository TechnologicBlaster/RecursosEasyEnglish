import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  static const String _themeKey = 'theme_mode';

  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadThemeFromPrefs();
  }

  bool get isDarkMode {
    if (_themeMode == ThemeMode.dark) return true;
    if (_themeMode == ThemeMode.light) return false;
    // Si es system, usar el del sistema
    return WidgetsBinding.instance.window.platformBrightness == Brightness.dark;
  }

  Future<void> _loadThemeFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeIndex = prefs.getInt(_themeKey);
      if (themeIndex != null && themeIndex >= 0 && themeIndex < ThemeMode.values.length) {
        _themeMode = ThemeMode.values[themeIndex];
      }
    } catch (e) {
      print('Error loading theme: $e');
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    
    _themeMode = mode;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeKey, mode.index);
    } catch (e) {
      print('Error saving theme: $e');
    }
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeMode == ThemeMode.light) {
      setThemeMode(ThemeMode.dark);
    } else if (_themeMode == ThemeMode.dark) {
      setThemeMode(ThemeMode.light);
    } else {
      // Si es system, cambiar según el sistema actual
      final isSystemDark = WidgetsBinding.instance.window.platformBrightness == Brightness.dark;
      setThemeMode(isSystemDark ? ThemeMode.light : ThemeMode.dark);
    }
  }

  // Método para cambiar directamente a claro
  void setLightMode() => setThemeMode(ThemeMode.light);

  // Método para cambiar directamente a oscuro
  void setDarkMode() => setThemeMode(ThemeMode.dark);

  // Método para seguir al sistema
  void setSystemMode() => setThemeMode(ThemeMode.system);
}