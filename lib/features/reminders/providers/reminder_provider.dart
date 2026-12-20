import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reminder.dart';

class ReminderProvider extends ChangeNotifier {
  static const _storageKey = 'pawtrack_reminders';

  List<Reminder> _reminders = [
    Reminder(
      id: 'r1',
      petId: '1',
      title: 'Вечернее кормление (лосось)',
      category: 'Кормление',
      dateTime: DateTime.now().add(const Duration(hours: 2)),
    ),
    Reminder(
      id: 'r2',
      petId: '2',
      title: 'Прогулка в парке 40 мин',
      category: 'Прогулка',
      dateTime: DateTime.now().add(const Duration(hours: 4)),
    ),
    Reminder(
      id: 'r3',
      petId: '1',
      title: 'Витамины для шерсти',
      category: 'Лекарства',
      dateTime: DateTime.now().add(const Duration(days: 1)),
    ),
  ];

  List<Reminder> get reminders => List.unmodifiable(_reminders);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      final list = jsonDecode(raw) as List<dynamic>;
      _reminders = list.map((e) => Reminder.fromJson(e as Map<String, dynamic>)).toList();
      notifyListeners();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_reminders.map((r) => r.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  void addReminder(Reminder reminder) {
    _reminders.insert(0, reminder);
    notifyListeners();
    _save();
  }

  void updateReminder(Reminder updated) {
    final index = _reminders.indexWhere((r) => r.id == updated.id);
    if (index != -1) {
      _reminders[index] = updated;
      notifyListeners();
      _save();
    }
  }

  void toggleDone(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      _reminders[index] = _reminders[index].copyWith(isDone: !_reminders[index].isDone);
      notifyListeners();
      _save();
    }
  }

  void deleteReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
    _save();
  }
}