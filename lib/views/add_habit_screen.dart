import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/habit_provider.dart';
import '../models/habit.dart';

class AddHabitScreen extends StatefulWidget {
  @override
  _AddHabitScreenState createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final TextEditingController _habitController = TextEditingController();
  String _selectedFrequency = "Diario";

  void _saveHabit() {
    if (_habitController.text.trim().isEmpty) return;

    final newHabit = Habit(
      name: _habitController.text.trim(),
      frequency: _selectedFrequency,
      completedDates: [],
    );

    Provider.of<HabitProvider>(context, listen: false).addHabit(newHabit);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Agregar Hábito"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _habitController,
              decoration: InputDecoration(
                labelText: "Nombre del hábito",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _selectedFrequency,
              decoration: InputDecoration(
                labelText: "Frecuencia",
                border: OutlineInputBorder(),
              ),
              items: ["Diario", "Semanal", "Mensual"]
                  .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedFrequency = value!;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveHabit,
              child: Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}

