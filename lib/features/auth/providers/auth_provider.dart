import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isInitialized = false;
  bool _isFirstLaunch = true;
  bool _isAuthenticated = false;
  String _userName = '';
  String _userEmail = '';

  bool get isInitialized => _isInitialized;
  bool get isFirstLaunch => _isFirstLaunch;
  bool get isAuthenticated => _isAuthenticated;
  String get userName => _userName;
  String get userEmail => _userEmail;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _isFirstLaunch = prefs.getBool('is_first_launch') ?? true;
    _isAuthenticated = prefs.getBool('is_authenticated') ?? false;
    _userName = prefs.getString('user_name') ?? 'Владелец';
    _userEmail = prefs.getString('user_email') ?? '';
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_first_launch', false);
    _isFirstLaunch = false;
    notifyListeners();
  }

  Future<String?> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_name', name.trim());
    await prefs.setString('saved_email', email.trim().toLowerCase());
    await prefs.setString('saved_password', password);

    await prefs.setBool('is_authenticated', true);
    await prefs.setString('user_name', name.trim());
    await prefs.setString('user_email', email.trim().toLowerCase());

    _userName = name.trim();
    _userEmail = email.trim().toLowerCase();
    _isAuthenticated = true;
    notifyListeners();
    return null;
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('saved_email');
    final savedPassword = prefs.getString('saved_password');
    final savedName = prefs.getString('saved_name') ?? 'Владелец';

    final normalizedEmail = email.trim().toLowerCase();

    // Разрешаем вход либо по зарегистрированным данным, либо по демо-аккаунту
    final isDemo = normalizedEmail == 'demo@pawtrack.ru' && password == '123456';
    final isRegistered = savedEmail == normalizedEmail && savedPassword == password;

    if (!isDemo && !isRegistered) {
      return 'Неверный email или пароль (демо: demo@pawtrack.ru / 123456)';
    }

    _userName = isDemo ? 'Демо-пользователь' : savedName;
    _userEmail = normalizedEmail;
    _isAuthenticated = true;

    await prefs.setBool('is_authenticated', true);
    await prefs.setString('user_name', _userName);
    await prefs.setString('user_email', _userEmail);
    notifyListeners();
    return null;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_authenticated', false);
    _isAuthenticated = false;
    notifyListeners();
  }
}