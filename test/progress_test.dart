import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toku/logic/progress.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('saves the best score, streak and missed words', () async {
    await Progress.saveQuiz(percent: 70, missed: {'One'}, correct: {});
    await Progress.saveQuiz(percent: 50, missed: {'Two'}, correct: {'One'});

    final progress = await Progress.load();
    expect(progress.best, 70);
    expect(progress.streak, 1);
    expect(progress.missed, {'Two'});
  });
}
