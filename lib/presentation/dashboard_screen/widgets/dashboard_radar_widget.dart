import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../theme/app_theme.dart';

class DashboardRadarWidget extends StatelessWidget {
  final double nutritionPercent;
  final double workoutPercent;
  final double streakPercent;
  final double perfectDaysPercent;
  final double consistencyPercent;

  const DashboardRadarWidget({
    super.key,
    required this.nutritionPercent,
    required this.workoutPercent,
    required this.streakPercent,
    required this.perfectDaysPercent,
    required this.consistencyPercent,
  });

  @override
  Widget build(BuildContext context) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Performance Radar',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF0EA5E9).withAlpha(38),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF0EA5E9), width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0EA5E9),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Live',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0EA5E9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Updates when tracker changes',
            style: GoogleFonts.manrope(
              fontSize: 12,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: RadarChart(
              RadarChartData(
                radarShape: RadarShape.polygon,
                tickCount: 4,
                ticksTextStyle: const TextStyle(
                  color: Colors.transparent,
                  fontSize: 0,
                ),
                radarBorderData: const BorderSide(
                  color: Color(0xFF2A2A2A),
                  width: 1,
                ),
                gridBorderData: const BorderSide(
                  color: Color(0xFF2A2A2A),
                  width: 1,
                ),
                tickBorderData: const BorderSide(
                  color: Color(0xFF2A2A2A),
                  width: 1,
                ),
                getTitle: (index, angle) {
                  final titles = [
                    'Nutrition',
                    'Workout',
                    'Streak',
                    'Perfect Days',
                    'Consistency',
                  ];
                  return RadarChartTitle(
                    text: titles[index],
                    angle: angle,
                    positionPercentageOffset: 0.15,
                  );
                },
                titleTextStyle: GoogleFonts.manrope(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textSecondary,
                ),
                titlePositionPercentageOffset: 0.15,
                dataSets: [
                  RadarDataSet(
                    dataEntries: [
                      RadarEntry(value: nutritionPercent * 100),
                      RadarEntry(value: workoutPercent * 100),
                      RadarEntry(value: streakPercent * 100),
                      RadarEntry(value: perfectDaysPercent * 100),
                      RadarEntry(value: consistencyPercent * 100),
                    ],
                    borderColor: const Color(0xFF0EA5E9),
                    fillColor: const Color(0xFF0EA5E9).withAlpha(38),
                    borderWidth: 2,
                    entryRadius: 3,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _LegendRow(
            items: [
              _LegendItem(
                color: AppTheme.green,
                label: 'Nutrition',
                percent: (nutritionPercent * 100).toStringAsFixed(0),
              ),
              _LegendItem(
                color: AppTheme.primaryOrange,
                label: 'Workout',
                percent: (workoutPercent * 100).toStringAsFixed(0),
              ),
              _LegendItem(
                color: const Color(0xFF0EA5E9),
                label: 'Streak',
                percent: (streakPercent * 100).toStringAsFixed(0),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _LegendRow(
            items: [
              _LegendItem(
                color: AppTheme.purple,
                label: 'Perfect Days',
                percent: (perfectDaysPercent * 100).toStringAsFixed(0),
              ),
              _LegendItem(
                color: const Color(0xFFF59E0B),
                label: 'Consistency',
                percent: (consistencyPercent * 100).toStringAsFixed(0),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  final List<_LegendItem> items;
  const _LegendRow({required this.items});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: item.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${item.label}: ${item.percent}%',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _LegendItem {
  final Color color;
  final String label;
  final String percent;
  const _LegendItem({
    required this.color,
    required this.label,
    required this.percent,
  });
}
