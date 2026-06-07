import 'package:fluent_ui/fluent_ui.dart';

class AppConstants {
  // Priority values
  static const int priorityLow = 1;
  static const int priorityMedium = 2;
  static const int priorityHigh = 3;

  // Priority labels
  static const String priorityLowLabel = 'Rendah';
  static const String priorityMediumLabel = 'Sedang';
  static const String priorityHighLabel = 'Tinggi';

  // Priority colors
  static const Color priorityLowColor = Color(0xFF0078D4);
  static const Color priorityMediumColor = Color(0xFFFF8C00);
  static const Color priorityHighColor = Color(0xFFE81123);

  // Filter values
  static const String filterAll = 'Semua';
  static const String filterActive = 'Aktif';
  static const String filterCompleted = 'Selesai';

  // Default values
  static const String defaultCategory = 'Pribadi';
  static const int defaultPriority = priorityMedium;

  // UI constants
  static const double cardElevation = 2.0;
  static const double borderRadius = 8.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Responsive breakpoints
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 900.0;
  static const double desktopBreakpoint = 1200.0;

  // Get priority label by value
  static String getPriorityLabel(int priority) {
    switch (priority) {
      case priorityLow:
        return priorityLowLabel;
      case priorityMedium:
        return priorityMediumLabel;
      case priorityHigh:
        return priorityHighLabel;
      default:
        return priorityMediumLabel;
    }
  }

  // Get priority color by value
  static Color getPriorityColor(int priority) {
    switch (priority) {
      case priorityLow:
        return priorityLowColor;
      case priorityMedium:
        return priorityMediumColor;
      case priorityHigh:
        return priorityHighColor;
      default:
        return priorityMediumColor;
    }
  }

  // Get all priorities
  static List<Map<String, dynamic>> get priorities => [
        {'value': priorityLow, 'label': priorityLowLabel},
        {'value': priorityMedium, 'label': priorityMediumLabel},
        {'value': priorityHigh, 'label': priorityHighLabel},
      ];
}
