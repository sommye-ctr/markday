import 'package:flutter/widgets.dart';

class MarkdayEvent {
  const MarkdayEvent({
    required this.title,
    required this.date,
    this.color,
    this.description,
  });

  final String title;

  /// Only the day is used to place the marker; the time is kept for display.
  final DateTime date;

  /// Falls back to the theme's primary colour.
  final Color? color;

  final String? description;
}
