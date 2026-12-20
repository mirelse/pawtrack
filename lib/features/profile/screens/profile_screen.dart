import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/main_nav_bar.dart';
import '../../auth/providers/auth_provider.dart';
import '../../pets/providers/pet_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final petsCount = context.watch<PetProvider>().pets.length;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Личный кабинет'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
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
                    child: Text(
                      auth.userName.isNotEmpty ? auth.userName[0].toUpperCase() : 'U',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: colors.onPrimaryContainer),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(auth.userName, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  Text(auth.userEmail, style: TextStyle(color: colors.onSurfaceVariant)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.pets),
              title: const Text('Мои питомцы'),
              trailing: Text('$petsCount', style: Theme.of(context).textTheme.titleMedium),
              onTap: () => context.go('/home'),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Настройки приложения'),
              subtitle: const Text('Тема оформления, уведомления, выход'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings'),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const MainNavBar(currentIndex: 3),
    );
  }
}