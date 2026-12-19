class MedicalRecord {
  final String id;
  final String petId;
  final String type; // Прививка, Осмотр, Анализы, Операция
  final String title;
  final String clinic;
  final DateTime date;
  final String notes;

  const MedicalRecord({
    required this.id,
    required this.petId,
    required this.type,
    required this.title,
    required this.clinic,
    required this.date,
    this.notes = '',
  });
}

class WeightEntry {
  final String id;
  final String petId;
  final double weightKg;
  final DateTime date;

  const WeightEntry({
    required this.id,
    required this.petId,
    required this.weightKg,
    required this.date,
  });
}