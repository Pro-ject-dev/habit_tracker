import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:habit_tracker/features/habits/domain/repositories/habit_repository.dart';
import 'package:habit_tracker/features/habits/data/models/habit.dart';

class HiveHabitRepository implements HabitRepository {
  static const String boxName = 'habits_box';
  
  Future<Box<String>> _getBox() async {
    return await Hive.openBox<String>(boxName);
  }

  @override
  Future<List<Habit>> getHabits() async {
    final box = await _getBox();
    return box.values
        .map((jsonStr) => Habit.fromJson(jsonDecode(jsonStr)))
        .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> saveHabit(Habit habit) async {
    final box = await _getBox();
    await box.put(habit.id, jsonEncode(habit.toJson()));
  }

  @override
  Future<void> deleteHabit(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  @override
  Future<void> toggleHabitCompletion(String habitId, DateTime date) async {
    final box = await _getBox();
    final jsonStr = box.get(habitId);
    if (jsonStr == null) return;

    final habit = Habit.fromJson(jsonDecode(jsonStr));
    
    List<DateTime> updatedDates = List.from(habit.completedDates);
    final existingIndex = updatedDates.indexWhere((d) => 
        d.year == date.year && d.month == date.month && d.day == date.day);

    if (existingIndex >= 0) {
      updatedDates.removeAt(existingIndex);
    } else {
      updatedDates.add(date);
    }

    final updatedHabit = habit.copyWith(completedDates: updatedDates);
    await box.put(habit.id, jsonEncode(updatedHabit.toJson()));
  }
}
