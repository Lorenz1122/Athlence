import 'package:flutter/material.dart';

/// Global app state shared between Tracker and Dashboard screens.
/// Uses ChangeNotifier for reactive updates.
class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  double _nutritionPercent = 0.0;
  double _workoutPercent = 0.0;
  String _notesText = '';

  double get nutritionPercent => _nutritionPercent;
  double get workoutPercent => _workoutPercent;
  String get notesText => _notesText;

  void setNutrition(double value) {
    _nutritionPercent = value;
    notifyListeners();
  }

  void setWorkout(double value) {
    _workoutPercent = value;
    notifyListeners();
  }

  void setNotes(String text) {
    _notesText = text;
    notifyListeners();
  }
}

/// InheritedNotifier to provide AppState down the widget tree.
class AppStateProvider extends InheritedNotifier<AppState> {
  const AppStateProvider({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final provider = context
        .dependOnInheritedWidgetOfExactType<AppStateProvider>();
    assert(provider != null, 'No AppStateProvider found in context');
    return provider!.notifier!;
  }
}
