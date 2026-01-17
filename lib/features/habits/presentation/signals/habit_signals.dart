import 'package:signals_flutter/signals_flutter.dart';
import 'package:habit_tracker/core/utils/date_utils.dart';

// UI State Signals
final selectedDateSignal = signal<DateTime>(HabitDateUtils.today);
final filterTypeSignal = signal<FilterType>(FilterType.all);

enum FilterType { all, today, week }

// Computed or derived signals can go here
