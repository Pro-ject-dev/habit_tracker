import 'package:habit_tracker/features/habits/data/models/habit.dart';
import 'package:habit_tracker/core/utils/date_utils.dart';

class HabitStatsService {
  /// Calculates the completion rate over the last [days] days.
  /// Returns a map of DateTime -> double (0.0 to 1.0) or simply count.
  /// For a heatmap, we might want simple completion count per day across all habits, 
  /// or for a single habit, boolean status.
  
  static Map<DateTime, int> getGlobalHeatmapData(List<Habit> habits, int daysLookback) {
    final Map<DateTime, int> heatmap = {};
    final today = HabitDateUtils.today;
    
    for (int i = 0; i < daysLookback; i++) {
      final date = today.subtract(Duration(days: i));
      int count = 0;
      for (final habit in habits) {
        if (habit.isCompletedOnDate(date)) {
          count++;
        }
      }
      if (count > 0) {
        heatmap[HabitDateUtils.normalizeDate(date)] = count;
      }
    }
    return heatmap;
  }

  static double getCompletionRate(Habit habit, int lastDays) {
    if (lastDays <= 0) return 0.0;
    int completedCount = 0;
    final today = HabitDateUtils.today;
    
    // This is a naive implementation; strictly speaking we should check if the habit was "active" 
    // on that day (frequency). For V1 analytics, we assume daily.
    // For V2 with frequency, we should only count "target days".
    
    int targetDaysCount = 0;

    for (int i = 0; i < lastDays; i++) {
       final date = today.subtract(Duration(days: i));
       // If habit creation was after this date, skip? 
       if (date.isBefore(HabitDateUtils.normalizeDate(habit.createdAt))) continue;
       
       targetDaysCount++;
       if (habit.isCompletedOnDate(date)) {
         completedCount++;
       }
    }
    
    if (targetDaysCount == 0) return 0.0;
    return completedCount / targetDaysCount;
  }
}
