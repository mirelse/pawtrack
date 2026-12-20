import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../pets/providers/pet_provider.dart';
import '../models/health_models.dart';
import '../providers/health_provider.dart';

class AnalyticsScreen extends StatelessWidget {
  final String petId;
  const AnalyticsScreen({super.key, required this.petId});

  void _showAddWeightDialog(BuildContext context) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Новый замер веса'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Вес (кг)', hintText: 'Например, 4.9'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Отмена')),
          FilledButton(
            onPressed: () {
              final value = double.tryParse(ctrl.text.replaceAll(',', '.'));
              if (value != null && value > 0) {
                context.read<HealthProvider>().addWeight(
                      WeightEntry(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        petId: petId,
                        weightKg: value,
                        date: DateTime.now(),
                      ),
                    );
                Navigator.pop(ctx);
              }
            },
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final petName = context.watch<PetProvider>().getById(petId)?.name ?? 'Питомец';
    final weights = context.watch<HealthProvider>().weightsForPet(petId);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text('Динамика веса: $petName')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 24, 16),
              child: SizedBox(
                height: 240,
                child: weights.isEmpty
                    ? const Center(child: Text('Нет данных для графика'))
                    : LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: true),
                          borderData: FlBorderData(show: false),
                          titlesData: FlTitlesData(
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 1,
                                getTitlesWidget: (value, _) {
                                  final i = value.toInt();
                                  if (i < 0 || i >= weights.length) return const SizedBox.shrink();
                                  final d = weights[i].date;
                                  return Text('${d.day}.${d.month}', style: const TextStyle(fontSize: 11));
                                },
                              ),
                            ),
                          ),
                          lineBarsData: [
                            LineChartBarData(
                              isCurved: true,
                              color: colors.primary,
                              barWidth: 3,
                              dotData: const FlDotData(show: true),
                              belowBarData: BarAreaData(
                                show: true,
                                color: colors.primary.withValues(alpha: 0.15),
                              ),
                              spots: [
                                for (int i = 0; i < weights.length; i++)
                                  FlSpot(i.toDouble(), weights[i].weightKg),
                              ],
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('История замеров', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ...weights.reversed.map(
            (w) => Card(
              child: ListTile(
                leading: const Icon(Icons.monitor_weight_outlined),
                title: Text('${w.weightKg} кг', style: const TextStyle(fontWeight: FontWeight.bold)),
                trailing: Text('${w.date.day.toString().padLeft(2, '0')}.${w.date.month.toString().padLeft(2, '0')}.${w.date.year}'),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddWeightDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Замер веса'),
      ),
    );
  }
}