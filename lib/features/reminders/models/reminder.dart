class Reminder {
  final String id;
  final String petId;
  final String title;
  final String category; // Кормление, Прогулка, Лекарства, Ветеринар
  final DateTime dateTime;
  final bool isDone;

  const Reminder({
    required this.id,
    required this.petId,
    required this.title,
    required this.category,
    required this.dateTime,
    this.isDone = false,
  });

  Reminder copyWith({bool? isDone}) {
    return Reminder(
      id: id,
      petId: petId,
      title: title,
      category: category,
      dateTime: dateTime,
      isDone: isDone ?? this.isDone,
    );
  }
}