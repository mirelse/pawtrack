import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/main_nav_bar.dart';
import '../../pets/providers/pet_provider.dart';
import '../providers/reminder_provider.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  String? _selectedPetId; // null = все питомцы

  IconData _iconForCategory(String category) {
    return switch (category) {
      'Кормление' => Icons.restaurant_outlined,
      'Прогулка' => Icons.directions_walk,
      'Лекарства' => Icons.medication_outlined,
      'Ветеринар' => Icons.local_hospital_outlined,
      _ => Icons.notifications_outlined,
    };
  }

  String _formatDateTime(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$d.$m в $h:$min';
  }

  @override
  Widget build(BuildContext context) {
    final pets = context.watch<PetProvider>().pets;
    final reminderProvider = context.watch<ReminderProvider>();
    final reminders = _selectedPetId == null
        ? reminderProvider.reminders
        : reminderProvider.reminders.where((r) => r.petId == _selectedPetId).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Напоминания')),
      body: Column(
        children: [
          // Фильтр по питомцам
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Все'),
                  selected: _selectedPetId == null,
                  onSelected: (_) => setState(() => _selectedPetId = null),
                ),
                const SizedBox(width: 8),
                ...pets.map((pet) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(pet.name),
                        selected: _selectedPetId == pet.id,
                        onSelected: (_) => setState(() => _selectedPetId = pet.id),
                      ),
                    )),
              ],
            ),
          ),
          Expanded(
            child: reminders.isEmpty
                ? const Center(child: Text('Напоминаний пока нет'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: reminders.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, index) {
                      final r = reminders[index];
                      final petName = context.read<PetProvider>().getById(r.petId)?.name ?? 'Питомец';
                      return Card(
                        child: CheckboxListTile(
                          value: r.isDone,
                          onChanged: (_) => reminderProvider.toggleDone(r.id),
                          secondary: Icon(_iconForCategory(r.category)),
                          title: Text(
                            r.title,
                            style: TextStyle(
                              decoration: r.isDone ? TextDecoration.lineThrough : null,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text('$petName • ${r.category} • ${_formatDateTime(r.dateTime)}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/reminders/add', extra: _selectedPetId),
        icon: const Icon(Icons.add_alarm),
        label: const Text('Задача'),
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 1),
    );
  }
}