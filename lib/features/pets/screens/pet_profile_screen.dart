import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/pet_provider.dart';

class PetProfileScreen extends StatelessWidget {
  final String petId;
  const PetProfileScreen({super.key, required this.petId});

  @override
  Widget build(BuildContext context) {
    final pet = context.watch<PetProvider>().getById(petId);
    final colors = Theme.of(context).colorScheme;

    if (pet == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Питомец')),
        body: const Center(child: Text('Питомец не найден')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/pet-form', extra: pet),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              context.read<PetProvider>().deletePet(pet.id);
              context.pop();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: colors.primaryContainer,
                    child: Icon(Icons.pets, size: 40, color: colors.onPrimaryContainer),
                  ),
                  const SizedBox(height: 12),
                  Text(pet.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                  Text('${pet.species} • ${pet.breed}', style: TextStyle(color: colors.onSurfaceVariant)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatBadge(label: 'Возраст', value: '${pet.ageYears} г.'),
                      _StatBadge(label: 'Вес', value: '${pet.weightKg} кг'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (pet.notes.isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.notes_outlined),
                title: const Text('Заметки'),
                subtitle: Text(pet.notes),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text('Разделы питомца', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.medical_information_outlined),
                  title: const Text('Медкарта'),
                  subtitle: const Text('Прививки, визиты к ветеринару'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/pet/${pet.id}/medcard'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.show_chart),
                  title: const Text('Аналитика и вес'),
                  subtitle: const Text('График динамики веса'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/pet/${pet.id}/analytics'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.alarm_add_outlined),
                  title: const Text('Добавить напоминание'),
                  subtitle: const Text('Кормление, прогулка или лекарства'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/reminders/add', extra: pet.id),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final String value;
  const _StatBadge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}