import 'package:material_ui/material_ui.dart';
import '../models/health_models.dart';

class HealthProvider extends ChangeNotifier {
  final List<MedicalRecord> _records = [
    MedicalRecord(
      id: 'm1',
      petId: '1',
      type: 'Прививка',
      title: 'Комплексная вакцинация (Мультифел)',
      clinic: 'ВетКлиника «Айболит»',
      date: DateTime(2026, 10, 12),
      notes: 'Перенёс отлично, следующая через год.',
    ),
    MedicalRecord(
      id: 'm2',
      petId: '2',
      type: 'Осмотр',
      title: 'Плановый осмотр и чистка зубов',
      clinic: 'Белый Клык',
      date: DateTime(2026, 11, 5),
      notes: 'Зубы и дёсны в норме.',
    ),
  ];

  final List<WeightEntry> _weights = [
    // Барсик (petId: 1)
    WeightEntry(id: 'w1', petId: '1', weightKg: 4.3, date: DateTime(2026, 8, 1)),
    WeightEntry(id: 'w2', petId: '1', weightKg: 4.5, date: DateTime(2026, 9, 1)),
    WeightEntry(id: 'w3', petId: '1', weightKg: 4.6, date: DateTime(2026, 10, 1)),
    WeightEntry(id: 'w4', petId: '1', weightKg: 4.8, date: DateTime(2026, 11, 1)),
    // Рекс (petId: 2)
    WeightEntry(id: 'w5', petId: '2', weightKg: 10.8, date: DateTime(2026, 8, 1)),
    WeightEntry(id: 'w6', petId: '2', weightKg: 11.0, date: DateTime(2026, 9, 1)),
    WeightEntry(id: 'w7', petId: '2', weightKg: 11.2, date: DateTime(2026, 10, 1)),
    WeightEntry(id: 'w8', petId: '2', weightKg: 11.4, date: DateTime(2026, 11, 1)),
  ];

  List<MedicalRecord> recordsForPet(String petId) =>
      _records.where((r) => r.petId == petId).toList();

  List<WeightEntry> weightsForPet(String petId) {
    final list = _weights.where((w) => w.petId == petId).toList();
    list.sort((a, b) => a.date.compareTo(b.date));
    return list;
  }

  void addRecord(MedicalRecord record) {
    _records.insert(0, record);
    notifyListeners();
  }

  void addWeight(WeightEntry entry) {
    _weights.add(entry);
    notifyListeners();
  }
}