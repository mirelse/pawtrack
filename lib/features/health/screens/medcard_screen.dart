import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../pets/providers/pet_provider.dart';
import '../providers/health_provider.dart';

class MedCardScreen extends StatelessWidget {
  final String petId;
  const MedCardScreen({super.key, required this.petId});

  IconData _iconForType(String type) {
    return switch (type) {
      'Прививка' => Icons.vaccines_outlined,
      'Осмотр' => Icons.medical_services_outlined,
      'Анализы' => Icons.biotech_outlined,
      _ => Icons.local_hospital_outlined,
    };
  }

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

  @override
  Widget build(BuildContext context) {
    final petName = context.watch<PetProvider>().getById(petId)?.name ?? 'Питомец';
    final records = context.watch<HealthProvider>().recordsForPet(petId);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text('Медкарта: $petName')),
      body: records.isEmpty
          ? const Center(child: Text('Медицинских записей пока нет'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: records.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (_, index) {
                final rec = records[index];
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: CircleAvatar(
                      backgroundColor: colors.primaryContainer,
                      child: Icon(_iconForType(rec.type), color: colors.onPrimaryContainer),
                    ),
                    title: Text(rec.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('${rec.type} • ${rec.clinic} • ${_formatDate(rec.date)}'),
                        if (rec.notes.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(rec.notes, style: TextStyle(color: colors.onSurfaceVariant)),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/pet/$petId/medcard/add'),
        icon: const Icon(Icons.add),
        label: const Text('Запись'),
      ),
    );
  }
}