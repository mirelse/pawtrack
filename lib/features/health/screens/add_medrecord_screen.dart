import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/health_models.dart';
import '../providers/health_provider.dart';

class AddMedRecordScreen extends StatefulWidget {
  final String petId;
  const AddMedRecordScreen({super.key, required this.petId});

  @override
  State<AddMedRecordScreen> createState() => _AddMedRecordScreenState();
}

class _AddMedRecordScreenState extends State<AddMedRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _clinicCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String _type = 'Прививка';
  DateTime _date = DateTime.now();

  final _types = const ['Прививка', 'Осмотр', 'Анализы', 'Операция'];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _clinicCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<HealthProvider>().addRecord(
          MedicalRecord(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            petId: widget.petId,
            type: _type,
            title: _titleCtrl.text.trim(),
            clinic: _clinicCtrl.text.trim(),
            date: _date,
            notes: _notesCtrl.text.trim(),
          ),
        );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Новая медзапись')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Тип записи'),
                items: _types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                onChanged: (v) => setState(() => _type = v ?? 'Прививка'),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Название (например, Вакцинация)'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Введите название' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _clinicCtrl,
                decoration: const InputDecoration(labelText: 'Клиника / врач'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Укажите клинику' : null,
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text('Дата: ${_date.day.toString().padLeft(2, '0')}.${_date.month.toString().padLeft(2, '0')}.${_date.year}'),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Комментарий / назначения'),
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _save, child: const Text('Сохранить запись')),
            ],
          ),
        ),
      ),
    );
  }
}