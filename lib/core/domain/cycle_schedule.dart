enum CycleFrequency { weekly, biWeekly, monthly }

List<DateTime> generateCycleDates({
  required DateTime firstDueDate,
  required int cycleCount,
  required CycleFrequency frequency,
}) {
  if (cycleCount < 1) {
    throw ArgumentError.value(cycleCount, 'cycleCount', 'Must be positive.');
  }

  final firstDate = _dateOnly(firstDueDate);
  return List<DateTime>.generate(cycleCount, (index) {
    switch (frequency) {
      case CycleFrequency.weekly:
        return firstDate.add(Duration(days: 7 * index));
      case CycleFrequency.biWeekly:
        return firstDate.add(Duration(days: 14 * index));
      case CycleFrequency.monthly:
        return _addAnchoredMonths(firstDate, index);
    }
  }, growable: false);
}

DateTime _dateOnly(DateTime date) {
  if (date.isUtc) {
    return DateTime.utc(date.year, date.month, date.day);
  }
  return DateTime(date.year, date.month, date.day);
}

DateTime _addAnchoredMonths(DateTime firstDate, int monthOffset) {
  final absoluteMonth = firstDate.month - 1 + monthOffset;
  final year = firstDate.year + absoluteMonth ~/ 12;
  final month = absoluteMonth % 12 + 1;
  final lastDayOfMonth = DateTime(
    firstDate.year,
    firstDate.month + monthOffset + 1,
    0,
  ).day;
  final day = firstDate.day > lastDayOfMonth ? lastDayOfMonth : firstDate.day;

  if (firstDate.isUtc) {
    return DateTime.utc(year, month, day);
  }
  return DateTime(year, month, day);
}
