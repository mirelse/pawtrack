import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/pet.dart';
import '../providers/pet_provider.dart';

class PetFormScreen extends StatefulWidget {
  final Pet? pet;
  const PetFormScreen({super.key, this.pet});

  @override
  State<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends State<PetFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _breedCtrl;
  late final TextEditingController _ageCtrl;
  late final TextEditingController _weightCtrl;
  late final TextEditingController _notesCtrl;
  late String _species;

  final _speciesList = const ['Кошка', 'Собака', 'Птица', 'Грызун', 'Другое'];

  @override
  void initState() {
    super.initState();
    final p = widget.pet;
    _nameCtrl = TextEditingController(text: p?.name ?? '');
    _breedCtrl = TextEditingController(text: p?.breed ?? '');
    _ageCtrl = TextEditingController(text: p != null ? p.ageYears.toString() : '');
    _weightCtrl = TextEditingController(text: p != null ? p.weightKg.toString() : '');
    _notesCtrl = TextEditingController(text: p?.notes ?? '');
    _species = p?.species ?? 'Кошка';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _breedCtrl.dispose();
    _ageCtrl.dispose();
    _weightCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<PetProvider>();
    final newPet = Pet(
      id: widget.pet?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      species: _species,
      breed: _breedCtrl.text.trim(),
      ageYears: double.parse(_ageCtrl.text.replaceAll(',', '.')),
      weightKg: double.parse(_weightCtrl.text.replaceAll(',', '.')),
      notes: _notesCtrl.text.trim(),
    );

    if (widget.pet == null) {
      provider.addPet(newPet);
    } else {
      provider.updatePet(newPet);
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.pet != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Редактировать питомца' : 'Новый питомец')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Кличка'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Введите кличку' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _species,
                decoration: const InputDecoration(labelText: 'Вид животного'),
                items: _speciesList.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => _species = v ?? 'Кошка'),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _breedCtrl,
                decoration: const InputDecoration(labelText: 'Порода'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Укажите породу' : null,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _ageCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Возраст (лет)'),
                      validator: (v) => double.tryParse((v ?? '').replaceAll(',', '.')) == null ? 'Число' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _weightCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Вес (кг)'),
                      validator: (v) => double.tryParse((v ?? '').replaceAll(',', '.')) == null ? 'Число' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Особенности и заметки'),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _save,
                child: Text(isEdit ? 'Сохранить изменения' : 'Добавить питомца'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}