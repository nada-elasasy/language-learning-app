import 'package:shared_preferences/shared_preferences.dart';
import 'package:toku/logic/streak.dart';

class Progress {
  const Progress({this.best = 0, this.streak = 0, this.missed = const {}});

  /// Best score as a percentage.
  final int best;
  final int streak;
  final Set<String> missed;

  static DateTime? _lastDay(SharedPreferences prefs) =>
      DateTime.tryParse(prefs.getString('lastDay') ?? '');

  static Future<Progress> load() async {
    final prefs = await SharedPreferences.getInstance();
    return Progress(
      best: prefs.getInt('best') ?? 0,
      streak: activeStreak(
          prefs.getInt('streak') ?? 0, _lastDay(prefs), DateTime.now()),
      missed: (prefs.getStringList('missed') ?? []).toSet(),
    );
  }

  static Future<void> saveQuiz({
    required int percent,
    required Set<String> missed,
    required Set<String> correct,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();

    if (percent > (prefs.getInt('best') ?? 0)) {
      await prefs.setInt('best', percent);
    }

    final words = (prefs.getStringList('missed') ?? []).toSet()
      ..addAll(missed)
      ..removeAll(correct);
    await prefs.setStringList('missed', words.toList());

    await prefs.setInt('streak',
        nextStreak(prefs.getInt('streak') ?? 0, _lastDay(prefs), today));
    await prefs.setString('lastDay', today.toIso8601String());
  }
}
