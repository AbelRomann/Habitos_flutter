import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/habit_provider.dart';
import 'add_habit_screen.dart';
import 'stats_screen.dart';
import 'habit_history_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final habitProvider = Provider.of<HabitProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Mis Hábitos'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => StatsScreen()),
              );
            },
          ),
        ],
      ),
      body: habitProvider.habits.isEmpty
          ? Center(child: Text('No tienes hábitos aún'))
          : ListView.builder(
        itemCount: habitProvider.habits.length,
        itemBuilder: (context, index) {
          final habit = habitProvider.habits[index];
          final today = DateTime.now();
          final todayDate = DateTime(today.year, today.month, today.day);
          final isCompleted =
          habit.completedDates.contains(todayDate);

          return ListTile(
            title: Text(habit.name),
            trailing: IconButton(
              icon: Icon(
                isCompleted
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: isCompleted ? Colors.green : Colors.grey,
              ),
              onPressed: () {
                habitProvider.toggleCompletion(habit);
              },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      HabitHistoryScreen(habit: habit),
                ),
              );
            },
            onLongPress: () {
              habitProvider.deleteHabit(habit);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddHabitScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

