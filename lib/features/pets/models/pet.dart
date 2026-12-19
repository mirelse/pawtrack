class Pet {
  final String id;
  final String name;
  final String species; // Собака, Кошка и т.д.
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
}