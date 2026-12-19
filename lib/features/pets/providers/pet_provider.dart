import 'package:flutter/material.dart';
import '../models/pet.dart';

class PetProvider extends ChangeNotifier {
  final List<Pet> _pets = [
    const Pet(
      id: '1',
      name: 'Барсик',
      species: 'Кошка',
      breed: 'Британская короткошёрстная',
      ageYears: 3.0,
      weightKg: 4.8,
      notes: 'Аллергия на курицу, любит сухой корм с лососем.',
    ),
    const Pet(
      id: '2',
      name: 'Рекс',
      species: 'Собака',
      breed: 'Корги Пемброк',
      ageYears: 2.5,
      weightKg: 11.4,
      notes: 'Активные прогулки 2 раза в день по 40 минут.',
    ),
  ];

  List<Pet> get pets => List.unmodifiable(_pets);

  Pet? getById(String id) {
    for (final pet in _pets) {
      if (pet.id == id) return pet;
    }
    return null;
  }

  void addPet(Pet pet) {
    _pets.add(pet);
    notifyListeners();
  }

  void updatePet(Pet updated) {
    final index = _pets.indexWhere((p) => p.id == updated.id);
    if (index != -1) {
      _pets[index] = updated;
      notifyListeners();
    }
  }

  void deletePet(String id) {
    _pets.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}