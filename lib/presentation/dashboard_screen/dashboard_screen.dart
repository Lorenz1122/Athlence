import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_state.dart';
import '../../widgets/app_navigation.dart';
import './widgets/dashboard_header_widget.dart';
import './widgets/dashboard_heatmap_widget.dart';
import './widgets/dashboard_metrics_widget.dart';
import './widgets/dashboard_monthly_progress_widget.dart';
import './widgets/dashboard_radar_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AthlenceScaffold(
      currentIndex: 1,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: AppState(),
          builder: (context, _) {
            final appState = AppState();
            final nutritionPercent = appState.nutritionPercent;
            final workoutPercent = appState.workoutPercent;
            final notesText = appState.notesText;

            // Derived metrics
            final streakDays = nutritionPercent > 0.5 && workoutPercent > 0.5
                ? 1
                : 0;
            final perfectDays = nutritionPercent >= 1.0 && workoutPercent >= 1.0
                ? 1
                : 0;
            final nutritionDays = nutritionPercent > 0 ? 1 : 0;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const DashboardHeaderWidget(),
                  const SizedBox(height: 20),
                  DashboardMetricsWidget(
                    streakDays: streakDays,
                    perfectDays: perfectDays,
                    nutritionDays: nutritionDays,
                  ),
                  const SizedBox(height: 20),
                  DashboardRadarWidget(
                    nutritionPercent: nutritionPercent,
                    workoutPercent: workoutPercent,
                    streakPercent:
                        nutritionPercent * 0.5 + workoutPercent * 0.5,
                    perfectDaysPercent: (nutritionPercent + workoutPercent) / 2,
                    consistencyPercent:
                        (nutritionPercent + workoutPercent) / 2 * 0.8,
                  ),
                  const SizedBox(height: 20),
                  DashboardMonthlyProgressWidget(
                    nutritionDays: (nutritionPercent * 30).round(),
                    workoutDays: (workoutPercent * 30).round(),
                  ),
                  if (notesText.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _DashboardNotesCard(notes: notesText),
                  ] else ...[
                    const SizedBox(height: 20),
                    _DashboardNotesCard(notes: ''),
                  ],
                  const SizedBox(height: 20),
                  const DashboardHeatmapWidget(),
                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DashboardNotesCard extends StatelessWidget {
  final String notes;
  const _DashboardNotesCard({required this.notes});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF2A2A2A), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6600).withAlpha(51),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.notes_rounded,
                  color: Color(0xFFFF6600),
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Today\'s Notes',
                style: GoogleFonts.manrope(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            notes.isEmpty
                ? 'No notes yet. Add notes in the Tracker tab.'
                : notes,
            style: GoogleFonts.manrope(
              fontSize: 14,
              color: notes.isEmpty
                  ? const Color(0xFF555555)
                  : const Color(0xFFAAAAAA),
              height: 1.5,
              fontStyle: notes.isEmpty ? FontStyle.italic : FontStyle.normal,
            ),
          ),
        ],
      ),
    );
  }
}
