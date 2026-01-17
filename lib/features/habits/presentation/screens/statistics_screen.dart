import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/habit_providers.dart';
import '../../domain/services/habit_stats_service.dart';
import '../widgets/habit_heatmap.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitsAsync = ref.watch(habitsListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: habitsAsync.when(
        data: (habits) {
          if (habits.isEmpty) return const Center(child: Text("No data yet"));
          
          final heatmapData = HabitStatsService.getGlobalHeatmapData(habits, 90);
          
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Activity Log',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              HabitHeatmap(dataset: heatmapData),
              const SizedBox(height: 32),
              
              // Future: More charts here
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Habits',
                      style: TextStyle(color: AppColors.onSurfaceVariant),
                    ),
                    Text(
                      '${habits.length}',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary
                      ),
                    ),
                  ],
                ),
              )
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
