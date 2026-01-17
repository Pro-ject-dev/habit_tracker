import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../providers/habit_providers.dart';
import '../signals/habit_signals.dart';
import '../widgets/habit_tile.dart';
import '../screens/add_habit_screen.dart';
import '../screens/statistics_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitsAsync = ref.watch(habitsListProvider);
    final selectedDate = selectedDateSignal.watch(context); // Signal Watch

    // Generate week dates centered or starting from today?
    // Let's show a sliding window of 2 weeks? Or just one week centered on today/selected.
    // For simplicity: Show current week.
    final weekDates = HabitDateUtils.getWeekDays(selectedDate); 
    // Actually getWeekDays usually starts from Monday or Sunday. 
    // Just show -3 to +3 days from today? 
    // Let's rely on getWeekDays implementation which I wrote (starts from weekday - 1, i.e. Monday).
    
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => AddHabitScreen.show(context),
        child: const Icon(Icons.add),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('Habits'),
            centerTitle: false,
            actions: [
                IconButton(
                  icon: const Icon(Icons.bar_chart),
                  onPressed: () {
                     Navigator.of(context).push(
                       MaterialPageRoute(builder: (_) => const StatisticsScreen())
                     );
                  },
                ),
               IconButton(
                 icon: const Icon(Icons.calendar_today),
                 onPressed: () {
                   // Add date picker if needed
                   showDatePicker(
                     context: context, 
                     initialDate: selectedDate, 
                     firstDate: DateTime(2025), 
                     lastDate: DateTime(2030)
                   ).then((d) {
                     if (d != null) selectedDateSignal.value = HabitDateUtils.normalizeDate(d);
                   });
                 },
               )
            ],
          ),
          
          // Calendar Strip
          SliverToBoxAdapter(
            child: SizedBox(
              height: 85,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: weekDates.length,
                itemBuilder: (context, index) {
                  final date = weekDates[index];
                  final isSelected = HabitDateUtils.isSameDay(date, selectedDate);
                  final isToday = HabitDateUtils.isSameDay(date, HabitDateUtils.today);
                  
                  return GestureDetector(
                    onTap: () {
                      selectedDateSignal.value = date;
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 60,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: isSelected 
                            ? AppColors.primary 
                            : (isToday ? AppColors.surfaceVariant : AppColors.surface),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.onSurface.withValues(alpha: 0.1),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            HabitDateUtils.formatDayName(date),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: isSelected 
                                  ? AppColors.onPrimary.withValues(alpha: 0.8) 
                                  : AppColors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            HabitDateUtils.formatDayNumber(date),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: isSelected 
                                  ? AppColors.onPrimary
                                  : AppColors.onSurface,
                            ),
                          ),
                          if (isToday && !isSelected)
                             Container(
                               margin: const EdgeInsets.only(top: 4),
                               width: 4, height: 4,
                               decoration: const BoxDecoration(
                                 color: AppColors.primary,
                                 shape: BoxShape.circle
                               ),
                             )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          
          const SliverPadding(padding: EdgeInsets.only(bottom: 16)),

          // Habits List
          habitsAsync.when(
            data: (habits) {
              if (habits.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 64.0),
                      child: Column(
                        children: [
                          Icon(Icons.checklist, size: 64, color: AppColors.onSurfaceVariant.withOpacity(0.2)),
                          const SizedBox(height: 16),
                          Text(
                            "No habits yet",
                            style: TextStyle(color: AppColors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final habit = habits[index];
                    return HabitTile(habit: habit);
                  },
                  childCount: habits.length,
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
            error: (err, stack) => SliverToBoxAdapter(child: Center(child: Text('Error: $err'))),
          ),
          
          const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
        ],
      ),
    );
  }
}
