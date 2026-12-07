DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

bool isSameDay(DateTime? a, DateTime? b) {
  if (a == null || b == null) return false;
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

DateTime firstOfMonth(DateTime date) => DateTime(date.year, date.month);

DateTime addMonths(DateTime month, int months) =>
    DateTime(month.year, month.month + months);

/// Every day in the grid for [month], as full Monday-to-Sunday weeks,
/// including the days from the months before and after that fill them.
List<DateTime> monthGridDays(DateTime month) {
  final first = firstOfMonth(month);
  // Day 0 of the next month is the last day of this one.
  final daysInMonth = DateTime(first.year, first.month + 1, 0).day;
  final leadingDays = first.weekday - DateTime.monday;
  final weeks = ((leadingDays + daysInMonth) / 7).ceil();

  // Build each day from its year, month and day rather than adding
  // Duration(days: 1), which skips or repeats a day around daylight saving.
  return List.generate(
    weeks * 7,
    (i) => DateTime(first.year, first.month, 1 - leadingDays + i),
  );
}
