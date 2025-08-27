import 'package:hive/hive.dart';

part 'habit.g.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String frequency; // Diario, Semanal, Mensual

  @HiveField(2)
  List<DateTime> completedDates;

  Habit({
    required this.name,
    required this.frequency,
    required this.completedDates,
  });
}
