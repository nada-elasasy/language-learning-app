import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:toku/data/words.dart';
import 'package:toku/logic/quiz_session.dart';

QuizSession newQuiz() =>
    QuizSession(pool: allWords, distractors: allWords, random: Random(1));

void main() {
  test('all correct answers give a full score', () {
    final quiz = newQuiz();
    while (!quiz.isFinished) {
      quiz.choose(quiz.current);
      quiz.next();
    }
    expect(quiz.score, 10);
    expect(quiz.missed, isEmpty);
  });

  test('a wrong answer is not counted and is saved for review', () {
    final quiz = newQuiz();
    final asked = quiz.current.en;
    quiz.choose(quiz.options.firstWhere((w) => w.en != asked));

    expect(quiz.score, 0);
    expect(quiz.missed, {asked});
  });

  test('a question can only be answered once', () {
    final quiz = newQuiz();
    quiz.choose(quiz.current);
    quiz.choose(quiz.current);

    expect(quiz.score, 1);
  });

  test('each question has four options including the answer', () {
    final quiz = newQuiz();

    expect(quiz.options.map((w) => w.en).toSet().length, 4);
    expect(quiz.options, contains(quiz.current));
  });

  test('options come from the same category', () {
    final quiz = newQuiz();
    while (!quiz.isFinished) {
      final group = [numberWords, familyWords, colorWords, phraseWords]
          .firstWhere((g) => g.contains(quiz.current));
      expect(quiz.options.every(group.contains), isTrue);
      expect(quiz.options.length, 4);
      quiz.choose(quiz.current);
      quiz.next();
    }
  });
}
