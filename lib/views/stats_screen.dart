import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/habit_provider.dart';
import '../models/habit.dart';
import 'package:intl/intl.dart';

class StatsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final habitProvider = Provider.of<HabitProvider>(context);

    int totalCompletados = 0;
    int rachaMaxima = 0;

    for (Habit habit in habitProvider.habits) {
      totalCompletados += habit.completedDates.length;

      // Calcular racha máxima
      int rachaActual = 0;
      int mejorRacha = 0;
      List<DateTime> fechas = habit.completedDates..sort();
      for (int i = 0; i < fechas.length; i++) {
        if (i == 0 || fechas[i].difference(fechas[i - 1]).inDays == 1) {
          rachaActual++;
        } else {
          rachaActual = 1;
        }
        if (rachaActual > mejorRacha) {
          mejorRacha = rachaActual;
        }
      }
      if (mejorRacha > rachaMaxima) {
        rachaMaxima = mejorRacha;
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text("Estadísticas")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: habitProvider.habits.isEmpty
            ? Center(child: Text("No hay datos para mostrar"))
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Total de días completados: $totalCompletados",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              "Mejor racha: $rachaMaxima días seguidos",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Text(
              "Últimas actividades:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: habitProvider.habits.length,
                itemBuilder: (context, index) {
                  final habit = habitProvider.habits[index];
                  return Card(
                    child: ListTile(
                      title: Text(habit.name),
                      subtitle: Text(
                        habit.completedDates.isNotEmpty
                            ? "Último: ${DateFormat('dd/MM/yyyy').format(habit.completedDates.last)}"
                            : "Sin registros",
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
