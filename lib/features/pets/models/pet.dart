class Pet {
  final String id;
  final String name;
  final String species;
  final String breed;
  final double ageYears;
  final double weightKg;
  final String notes;

  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.ageYears,
    required this.weightKg,
    this.notes = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'species': species,
        'breed': breed,
        'ageYears': ageYears,
        'weightKg': weightKg,
        'notes': notes,
      };

  factory Pet.fromJson(Map<String, dynamic> json) => Pet(
        id: json['id'] as String,
        name: json['name'] as String,
        species: json['species'] as String,
        breed: json['breed'] as String,
        ageYears: (json['ageYears'] as num).toDouble(),
        weightKg: (json['weightKg'] as num).toDouble(),
        notes: json['notes'] as String? ?? '',
      );
}