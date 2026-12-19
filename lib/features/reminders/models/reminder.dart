class Reminder {
  final String id;
  final String petId;
  final String title;
  final String category;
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

  Map<String, dynamic> toJson() => {
        'id': id,
        'petId': petId,
        'title': title,
        'category': category,
        'dateTime': dateTime.toIso8601String(),
        'isDone': isDone,
      };

  factory Reminder.fromJson(Map<String, dynamic> json) => Reminder(
        id: json['id'] as String,
        petId: json['petId'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        dateTime: DateTime.parse(json['dateTime'] as String),
        isDone: json['isDone'] as bool? ?? false,
      );
}