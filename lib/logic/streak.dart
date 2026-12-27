/// Days between two calendar dates, ignoring the time of day.
int _daysBetween(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day)
        .difference(DateTime.utc(from.year, from.month, from.day))
        .inDays;

/// The streak after finishing a quiz today.
int nextStreak(int current, DateTime? lastDay, DateTime today) {
  if (lastDay == null) return 1;
  final gap = _daysBetween(lastDay, today);
  if (gap == 0) return current;
  return gap == 1 ? current + 1 : 1;
}

/// The streak to display: it is lost after a full day without a quiz.
int activeStreak(int current, DateTime? lastDay, DateTime today) {
  if (lastDay == null || _daysBetween(lastDay, today) > 1) return 0;
  return current;
}
