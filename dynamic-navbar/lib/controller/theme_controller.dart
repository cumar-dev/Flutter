import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the current theme mode and remembers it between launches.
class ThemeController extends ChangeNotifier {
  static const _key = 'is_dark_mode';

  bool _isDark = false;
  bool get isDark => _isDark;

  ThemeMode get mode => _isDark ? ThemeMode.dark : ThemeMode.light;

  /// Call once before runApp so the first frame already uses the saved theme.
  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isDark = prefs.getBool(_key) ?? false;
    } catch (_) {
      _isDark = false;
    }
  }

  Future<void> setDark(bool value) async {
    if (_isDark == value) return;
    _isDark = value;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_key, value);
    } catch (_) {
      // Saving is best-effort; the theme still changes for this session.
    }
  }

  Future<void> toggle() => setDark(!_isDark);
}
