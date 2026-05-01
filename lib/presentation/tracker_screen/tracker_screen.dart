import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../widgets/app_navigation.dart';
import './widgets/tracker_calendar_widget.dart';
import './widgets/tracker_notes_widget.dart';
import './widgets/tracker_progress_bar_widget.dart';

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  DateTime _selectedDate = DateTime(2026, 5, 1);

  void _onDateSelected(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    return AthlenceScaffold(
      currentIndex: 0,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TrackerCalendarWidget(
                selectedDate: _selectedDate,
                onDateSelected: _onDateSelected,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _SelectedDateHeader(date: _selectedDate),
                    const SizedBox(height: 16),
                    AnimatedBuilder(
                      animation: appState,
                      builder: (context, _) {
                        return Column(
                          children: [
                            TrackerProgressBarWidget(
                              label: 'Nutrition',
                              sublabel: 'Healthy eating done',
                              percent: appState.nutritionPercent,
                              fillColor: const Color(0xFFFF6600),
                              thumbEmoji: '🥗',
                              onChanged: (val) => appState.setNutrition(val),
                            ),
                            const SizedBox(height: 14),
                            TrackerProgressBarWidget(
                              label: 'Workout',
                              sublabel: 'Training session done',
                              percent: appState.workoutPercent,
                              fillColor: const Color(0xFFFF6600),
                              thumbEmoji: '💪',
                              onChanged: (val) => appState.setWorkout(val),
                            ),
                            const SizedBox(height: 14),
                            TrackerNotesWidget(
                              text: appState.notesText,
                              onChanged: (text) => appState.setNotes(text),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectedDateHeader extends StatelessWidget {
  final DateTime date;
  const _SelectedDateHeader({required this.date});

  String _formatDate(DateTime d) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final dayName = days[d.weekday - 1];
    final monthName = months[d.month - 1];
    return '$dayName, $monthName ${d.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatDate(date),
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Color(0xFFFFFFFF),
      ),
    );
  }
}
