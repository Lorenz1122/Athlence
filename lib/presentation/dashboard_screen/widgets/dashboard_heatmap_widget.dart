import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class DashboardHeatmapWidget extends StatelessWidget {
  const DashboardHeatmapWidget({super.key});

  // Generate mock heatmap data for May 2025
  List<List<double>> _generateHeatmapData() {
    // 5 weeks x 7 days
    return [
      [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
    ];
  }

  Color _cellColor(double value) {
    if (value == 0) return AppTheme.surfaceVariant;
    if (value < 0.3) return AppTheme.primaryOrange.withAlpha(77);
    if (value < 0.6) return AppTheme.primaryOrange.withAlpha(153);
    return AppTheme.primaryOrange;
  }

  @override
  Widget build(BuildContext context) {
    final data = _generateHeatmapData();
    final dayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.cardBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Activity Heatmap',
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'May 2025',
            style: GoogleFonts.manrope(
              fontSize: 12,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          // Day labels
          Row(
            children: dayLabels
                .map(
                  (d) => Expanded(
                    child: Center(
                      child: Text(
                        d,
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 6),
          // Heatmap grid
          ...data.asMap().entries.map((entry) {
            final weekIndex = entry.key;
            final week = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: week.asMap().entries.map((cellEntry) {
                  final dayIndex = cellEntry.key;
                  final value = cellEntry.value;
                  final dayNumber = weekIndex * 7 + dayIndex + 1;
                  final isToday = dayNumber == 1;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            color: isToday
                                ? AppTheme.primaryOrange
                                : _cellColor(value),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          }),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Less',
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  color: AppTheme.textMuted,
                ),
              ),
              const SizedBox(width: 4),
              ...List.generate(
                5,
                (i) => Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(left: 3),
                  decoration: BoxDecoration(
                    color: i == 0
                        ? AppTheme.surfaceVariant
                        : AppTheme.primaryOrange.withOpacity(0.2 + i * 0.2),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                'More',
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  color: AppTheme.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
