import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/habit.dart';

class HabitHistoryScreen extends StatelessWidget {
  final Habit habit;

  const HabitHistoryScreen({Key? key, required this.habit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Convertimos las fechas completadas a un Set para búsqueda rápida
    final completedDatesSet = habit.completedDates
        .map((date) => DateTime(date.year, date.month, date.day))
        .toSet();

    return Scaffold(
      appBar: AppBar(title: Text("Historial - ${habit.name}")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TableCalendar(
          focusedDay: DateTime.now(),
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2100, 12, 31),
          calendarFormat: CalendarFormat.month,
          availableCalendarFormats: const {CalendarFormat.month: "Mes"},
          calendarBuilders: CalendarBuilders(
            defaultBuilder: (context, day, focusedDay) {
              final isCompleted = completedDatesSet.contains(
                DateTime(day.year, day.month, day.day),
              );
              return Container(
                margin: const EdgeInsets.all(4.0),
                decoration: BoxDecoration(
                  color: isCompleted ? Colors.green[300] : Colors.transparent,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${day.day}',
                  style: TextStyle(
                    color: isCompleted ? Colors.white : Colors.black,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
