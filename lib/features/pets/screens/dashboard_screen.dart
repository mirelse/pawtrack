import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/main_nav_bar.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/pet_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userName = context.watch<AuthProvider>().userName;
    final pets = context.watch<PetProvider>().pets;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Привет, $userName!'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: pets.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.pets, size: 64, color: colors.outline),
                  const SizedBox(height: 12),
                  const Text('Пока нет ни одного питомца'),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => context.push('/pet-form'),
                    icon: const Icon(Icons.add),
                    label: const Text('Добавить питомца'),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: pets.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                final pet = pets[index];
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: colors.primaryContainer,
                      child: Icon(
                        pet.species == 'Кошка' ? Icons.pets : Icons.cruelty_free,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    title: Text(pet.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${pet.species} • ${pet.breed}\n${pet.ageYears} г. • ${pet.weightKg} кг'),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/pet/${pet.id}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/pet-form'),
        icon: const Icon(Icons.add),
        label: const Text('Питомец'),
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 0),
    );
  }
}