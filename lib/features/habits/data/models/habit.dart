import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:habit_tracker/core/utils/date_utils.dart';
import 'package:habit_tracker/features/habits/data/models/habit_frequency.dart';

part 'habit.freezed.dart';
part 'habit.g.dart';

@freezed
abstract class Habit with _$Habit {
  const Habit._();

  const factory Habit({
    required String id,
    required String title,
    @Default('') String description,
    required DateTime createdAt,
    @Default([]) List<DateTime> completedDates,
    @Default(HabitFrequency.daily) HabitFrequency frequency,
    @Default([]) List<int> targetWeekdays,
    @Default(1) int targetCountPerDay,
  }) = _Habit;

  factory Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);

  int get streak => HabitDateUtils.calculateStreak(completedDates);
  
  bool isCompletedOnDate(DateTime date) {
    return completedDates.any((d) => HabitDateUtils.isSameDay(d, date));
  }
}
