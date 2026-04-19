import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeNotifier extends ChangeNotifier {
  static const _prefKey = 'theme_mode'; // values: 'system', 'light', 'dark'
  ThemeMode _mode = ThemeMode.system;

  ThemeNotifier() {
    _loadFromPrefs();
  }

  ThemeMode get mode => _mode;

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString(_prefKey) ?? 'system';
    _mode = (s == 'light') ? ThemeMode.light : (s == 'dark' ? ThemeMode.dark : ThemeMode.system);
    notifyListeners();
  }

  Future<void> setMode(ThemeMode m) async {
    _mode = m;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    final s = (m == ThemeMode.light) ? 'light' : (m == ThemeMode.dark ? 'dark' : 'system');
    await prefs.setString(_prefKey, s);
  }
}
