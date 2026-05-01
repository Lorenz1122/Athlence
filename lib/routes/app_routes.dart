import 'package:flutter/material.dart';

import '../presentation/analyse_sport_selection_screen/analyse_sport_selection_screen.dart';
import '../presentation/dashboard_screen/dashboard_screen.dart';
import '../presentation/tracker_screen/tracker_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String trackerScreen = '/tracker-screen';
  static const String analyseSportSelectionScreen =
      '/analyse-sport-selection-screen';
  static const String dashboardScreen = '/dashboard-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const DashboardScreen(),
    trackerScreen: (context) => const TrackerScreen(),
    analyseSportSelectionScreen: (context) =>
        const AnalyseSportSelectionScreen(),
    dashboardScreen: (context) => const DashboardScreen(),
  };
}
