import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../pets/providers/pet_provider.dart';
import '../models/reminder.dart';
import '../providers/reminder_provider.dart';

class AddReminderScreen extends StatefulWidget {
  final String? initialPetId;
  const AddReminderScreen({super.key, this.initialPetId});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  String? _selectedPetId;
  String _category = 'Кормление';
  DateTime _date = DateTime.now();
  TimeOfDay _time = TimeOfDay.now();

  final _categories = const ['Кормление', 'Прогулка', 'Лекарства', 'Ветеринар'];

  @override
  void initState() {
    super.initState();
    final pets = context.read<PetProvider>().pets;
    _selectedPetId = widget.initialPetId ?? (pets.isNotEmpty ? pets.first.id : null);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate() || _selectedPetId == null) return;

    final scheduledAt = DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);
    context.read<ReminderProvider>().addReminder(
          Reminder(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            petId: _selectedPetId!,
            title: _titleCtrl.text.trim(),
            category: _category,
            dateTime: scheduledAt,
          ),
        );

    final pushOn = context.read<ThemeProvider>().pushEnabled;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          pushOn
              ? 'Напоминание создано — Push придёт в ${_time.format(context)}'
              : 'Напоминание создано (Push-уведомления отключены в настройках)',
        ),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final pets = context.watch<PetProvider>().pets;

    return Scaffold(
      appBar: AppBar(title: const Text('Новое напоминание')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _selectedPetId,
                decoration: const InputDecoration(labelText: 'Питомец'),
                items: pets.map((p) => DropdownMenuItem(value: p.id, child: Text(p.name))).toList(),
                onChanged: (v) => setState(() => _selectedPetId = v),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Что нужно сделать?'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Введите название задачи' : null,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: _categories
                    .map((c) => ChoiceChip(
                          label: Text(c),
                          selected: _category == c,
                          onSelected: (_) => setState(() => _category = c),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.calendar_today_outlined),
                      label: Text('${_date.day.toString().padLeft(2, '0')}.${_date.month.toString().padLeft(2, '0')}.${_date.year}'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.access_time),
                      label: Text(_time.format(context)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _save,
                child: const Text('Сохранить напоминание'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}