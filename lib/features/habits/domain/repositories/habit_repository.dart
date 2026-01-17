import 'package:habit_tracker/features/habits/data/models/habit.dart';

abstract class HabitRepository {
  Future<List<Habit>> getHabits();
  Future<void> saveHabit(Habit habit);
  Future<void> deleteHabit(String id);
  Future<void> toggleHabitCompletion(String habitId, DateTime date);
}
