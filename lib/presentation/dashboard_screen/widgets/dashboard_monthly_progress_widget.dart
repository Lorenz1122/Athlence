import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class DashboardMonthlyProgressWidget extends StatelessWidget {
  final int nutritionDays;
  final int workoutDays;

  const DashboardMonthlyProgressWidget({
    super.key,
    required this.nutritionDays,
    required this.workoutDays,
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
          Text(
            'Monthly Progress',
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          _ProgressRow(
            icon: Icons.restaurant,
            label: 'Nutrition',
            days: nutritionDays,
            total: 30,
            color: AppTheme.primaryOrange,
          ),
          const SizedBox(height: 14),
          _ProgressRow(
            icon: Icons.directions_run,
            label: 'Workout',
            days: workoutDays,
            total: 30,
            color: AppTheme.primaryOrange,
          ),
        ],
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final int days;
  final int total;
  final Color color;

  const _ProgressRow({
    required this.icon,
    required this.label,
    required this.days,
    required this.total,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
        ),
        Text(
          '$days / $total days',
          style: GoogleFonts.manrope(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: color,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
