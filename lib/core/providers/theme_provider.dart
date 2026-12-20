import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _pushEnabled = true;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;
  bool get pushEnabled => _pushEnabled;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkSaved = prefs.getBool('is_dark_theme') ?? true;
    _themeMode = isDarkSaved ? ThemeMode.dark : ThemeMode.light;
    _pushEnabled = prefs.getBool('push_enabled') ?? true;
    notifyListeners();
  }

  Future<void> toggleTheme(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark_theme', isDark);
  }

  Future<void> togglePush(bool enabled) async {
    _pushEnabled = enabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('push_enabled', enabled);
  }
}