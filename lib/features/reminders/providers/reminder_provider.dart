import 'package:flutter/material.dart';
import '../models/reminder.dart';

class ReminderProvider extends ChangeNotifier {
  final List<Reminder> _reminders = [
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

  void addReminder(Reminder reminder) {
    _reminders.insert(0, reminder);
    notifyListeners();
  }

  void updateReminder(Reminder updated) {
    final index = _reminders.indexWhere((r) => r.id == updated.id);
    if (index != -1) {
      _reminders[index] = updated;
      notifyListeners();
    }
  }

  void toggleDone(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      _reminders[index] = _reminders[index].copyWith(isDone: !_reminders[index].isDone);
      notifyListeners();
    }
  }

  void deleteReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}