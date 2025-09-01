import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/fitness.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({Key? key}) : super(key: key);

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _stepsCtrl = TextEditingController();
  final _workoutCtrl = TextEditingController();
  final _calCtrl = TextEditingController();
  DateTime _picked = DateTime.now();

  @override
  void dispose() {
    _stepsCtrl.dispose();
    _workoutCtrl.dispose();
    _calCtrl.dispose();
    super.dispose();
  }

  String get _dateString => _picked.toIso8601String().split('T')[0];

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    final f = Fitness(
      date: _dateString,
      steps: int.parse(_stepsCtrl.text),
      workoutMinutes: int.parse(_workoutCtrl.text),
      calories: int.parse(_calCtrl.text),
    );
    await DBHelper().insertFitness(f);
    Navigator.of(context).pop(true); // return true to indicate refresh
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _picked,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
    );
    if (d != null) setState(() => _picked = d);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Entry')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: Text('Date: $_dateString')),
                  TextButton(onPressed: _pickDate, child: const Text('Change'))
                ],
              ),
              TextFormField(
                controller: _stepsCtrl,
                decoration: const InputDecoration(labelText: 'Steps'),
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.isEmpty) ? 'Enter steps' : null,
              ),
              TextFormField(
                controller: _workoutCtrl,
                decoration: const InputDecoration(labelText: 'Workout minutes'),
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.isEmpty) ? 'Enter workout time' : null,
              ),
              TextFormField(
                controller: _calCtrl,
                decoration: const InputDecoration(labelText: 'Calories'),
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.isEmpty) ? 'Enter calories' : null,
              ),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: _save, child: const Text('Save'))
            ],
          ),
        ),
      ),
    );
  }
}
