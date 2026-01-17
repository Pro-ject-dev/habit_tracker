import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:habit_tracker/features/habits/data/models/habit.dart';
import 'package:habit_tracker/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:habit_tracker/features/habits/domain/repositories/habit_repository.dart';
import 'package:habit_tracker/features/habits/presentation/signals/habit_signals.dart';
import 'package:habit_tracker/core/utils/date_utils.dart';

part 'habit_providers.g.dart';

// Dependency Injection
@Riverpod(keepAlive: true)
HabitRepository habitRepository(Ref ref) {
  return HiveHabitRepository();
}

// Habits List Logic
@riverpod
class HabitsList extends _$HabitsList {
  @override
  FutureOr<List<Habit>> build() async {
    final repository = ref.watch(habitRepositoryProvider);
    return await repository.getHabits();
  }

  Future<void> addHabit(String title, String description) async {
    final repository = ref.read(habitRepositoryProvider);
    final newHabit = Habit(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // or UUID
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    
    // Optimistic update or wait?
    // Let's reload for simplicity in V1, or manipulate state.
    state = const AsyncValue.loading();
    await repository.saveHabit(newHabit);
    state = await AsyncValue.guard(() => repository.getHabits());
  }

  Future<void> deleteHabit(String id) async {
     final repository = ref.read(habitRepositoryProvider);
     state = const AsyncValue.loading();
     await repository.deleteHabit(id);
     state = await AsyncValue.guard(() => repository.getHabits());
  }

  Future<void> toggleCompletion(String id, DateTime date) async {
    final repository = ref.read(habitRepositoryProvider);
    
    // Optimistic Update
    final previousState = state.value;
    if (previousState != null) {
      final index = previousState.indexWhere((h) => h.id == id);
      if (index != -1) {
        final habit = previousState[index];
        final isCompleted = habit.isCompletedOnDate(date);
        List<DateTime> newDates = List.from(habit.completedDates);
        if (isCompleted) {
          newDates.removeWhere((d) => HabitDateUtils.isSameDay(d, date));
        } else {
          newDates.add(date);
        }
        final newHabit = habit.copyWith(completedDates: newDates);
        
         List<Habit> newList = List.from(previousState);
         newList[index] = newHabit;
         state = AsyncValue.data(newList);
      }
    }

    // Persist
    await repository.toggleHabitCompletion(id, date);
    // Refresh to ensure consistency
    ref.invalidateSelf(); 
  }
}

// Filtered Habits Provider (combining Riverpod + Signals logic via read? No, best to keep separate)
// Actually, Riverpod provider can watch signals if using `riverpod_signals` or just pass parameters.
// But user said "UI reacts via signals".
// So the UI will watch the signal for the date, and the list provider for data.
// We can have a provider that takes the date as family, or just filter in UI.
// Let's create a computed provider that filters based on the selected date if needed.
// Or just return all habits and let UI filter?
// User asked for "UI filters (Today / Week / All)". 
// "Today" means habits scheduled for today (if we had frequency) or just "Status for today".
// "Weekly" might be progress.
// Assuming "All" habits list is the source of truth.
