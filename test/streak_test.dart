import 'package:flutter_test/flutter_test.dart';
import 'package:toku/logic/streak.dart';

void main() {
  final today = DateTime(2026, 3, 10, 9);

  test('streak grows only once per day', () {
    expect(nextStreak(0, null, today), 1);
    expect(nextStreak(2, DateTime(2026, 3, 9, 23), today), 3);
    expect(nextStreak(3, DateTime(2026, 3, 10, 1), today), 3);
  });

  test('streak resets after a missed day', () {
    expect(nextStreak(5, DateTime(2026, 3, 8), today), 1);
    expect(activeStreak(5, DateTime(2026, 3, 8), today), 0);
  });
}
