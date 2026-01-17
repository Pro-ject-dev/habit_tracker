import 'package:intl/intl.dart';

class HabitDateUtils {
  static DateTime get today => normalizeDate(DateTime.now());

  static DateTime normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static String formatDayName(DateTime date) {
    return DateFormat.E().format(date); // Mon, Tue
  }

  static String formatDayNumber(DateTime date) {
    return DateFormat.d().format(date); // 12, 31
  }

  static String formatFullDate(DateTime date) {
    return DateFormat.yMMMMd().format(date); // January 12, 2024
  }

  static List<DateTime> getWeekDays(DateTime referenceDate) {
    final startOfWeek = referenceDate.subtract(Duration(days: referenceDate.weekday - 1));
    return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }
  
  static int calculateStreak(List<DateTime> completedDates) {
    if (completedDates.isEmpty) return 0;

    // Sort dates descending
    final sortedDates = completedDates.map(normalizeDate).toSet().toList()
      ..sort((a, b) => b.compareTo(a));

    if (sortedDates.isEmpty) return 0;

    int streak = 0;
    DateTime current = today;

    // Check if completed today using simple comparison
    if (sortedDates.contains(current)) {
      streak++;
      current = current.subtract(const Duration(days: 1));
    } else if (sortedDates.contains(current.subtract(const Duration(days: 1)))) {
       // If not completed today, but completed yesterday, streak continues from yesterday
       current = current.subtract(const Duration(days: 1));
    } else {
      // Streak broken
      return 0;
    }

    while (sortedDates.contains(current)) {
      streak++; // Wait this might double count if I already counted today.
      // Actually simpler logic:
      // Iterate back from today (or yesterday if today is missing)
    }
    
    return _calculateStreakLogic(sortedDates);
  }

  static int _calculateStreakLogic(List<DateTime> sortedUniqueDates) {
    // Assumes sorted descending
    if (sortedUniqueDates.isEmpty) return 0;

    int streak = 0;
    DateTime checkDate = today;
    
    // Allow streak to continue if today is missed but yesterday was done
    // If today is DONE, start from today.
    // If today is NOT done, but YESTERDAY is done, start from yesterday.
    
    bool todayDone = sortedUniqueDates.any((d) => isSameDay(d, checkDate));
    if (!todayDone) {
      checkDate = checkDate.subtract(const Duration(days: 1));
      bool yesterdayDone = sortedUniqueDates.any((d) => isSameDay(d, checkDate));
      if (!yesterdayDone) return 0;
    }

    // Now count backwards
    while (true) {
      if (sortedUniqueDates.any((d) => isSameDay(d, checkDate))) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }
}
