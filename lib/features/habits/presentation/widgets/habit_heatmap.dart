import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';

class HabitHeatmap extends StatelessWidget {
  final Map<DateTime, int> dataset;
  final int daysLookback;
  
  const HabitHeatmap({
    super.key, 
    required this.dataset, 
    this.daysLookback = 90 // Approximating a quarter
  });

  @override
  Widget build(BuildContext context) {
    // Generate dates based on lookback
    // Ideally we prefer a GitHub style layout (weeks as columns, days as rows 7xN).
    // Flutter GridView flows row by row or col by col.
    // Let's use a Wrap or custom LayoutBuilder for a truly flexible heatmap, 
    // or a simple logical grid.
    
    // For simplicity and aesthetic, let's just do a row of squares scrolling horizontally
    // OR a standard 7-row grid (weeks).
    
    return SizedBox(
      height: 140, // Enough for 7 days * size
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        reverse: true, // Show newest on right? Usually GitHub shows Jan -> Dec (Left to Right).
        // If we want Left->Right ending Today, we need to calculate start date.
        
        itemCount: daysLookback,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7, 
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 1.0,
        ),
        itemBuilder: (context, index) {
          // GitHub calculates from Left top? 
          // Let's just do a linear stream for now or reverse it.
          // If we reverse: index 0 is "bottom right" usually?
          // Let's calculate exact date for this cell.
          
          // Let's assume we want to fill from "Today" backwards to "Start".
          // But visual order: Oldest -> Newest (Left -> Right).
          
          final today = HabitDateUtils.today;
          // To align weeks properly, we need to find the "End" (Today) weekday.
          // This is getting complex for a simple grid.
          // Simplification: Just show last X days in reverse chron order? No that looks weird.
          
          // Let's render: Newest at the end (Right).
          final startDate = today.subtract(Duration(days: daysLookback - 1));
          final date = startDate.add(Duration(days: index));
          final normalized = HabitDateUtils.normalizeDate(date);
          final count = dataset[normalized] ?? 0;
          
          final intensity = (count / 5).clamp(0.0, 1.0); // Assume 5 habits is "full"
          
          return Tooltip(
            message: '${HabitDateUtils.formatFullDate(date)}: $count habits',
            child: Container(
              decoration: BoxDecoration(
                color: count == 0 
                  ? AppColors.surfaceVariant.withValues(alpha: 0.3)
                  : AppColors.primary.withValues(alpha: 0.2 + (0.8 * intensity)),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          );
        },
      ),
    );
  }
}
