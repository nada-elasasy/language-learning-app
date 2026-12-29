import 'dart:math';
import 'package:toku/data/words.dart';
import 'package:toku/models/word.dart';

/// Quiz state and scoring, kept apart from the UI so it can be tested.
class QuizSession {
  QuizSession({
    required List<Word> pool,
    required this.distractors,
    int length = 10,
    Random? random,
  }) : _random = random ?? Random() {
    questions = (List.of(pool)..shuffle(_random)).take(length).toList();
    _prepare();
  }

  final List<Word> distractors;
  final Random _random;

  late final List<Word> questions;
  List<Word> options = [];
  Word? selected;
  int index = 0;
  int score = 0;
  final Set<String> missed = {};
  final Set<String> correct = {};

  bool get isFinished => index >= questions.length;
  Word get current => questions[index];

  void _prepare() {
    if (isFinished) return;
    selected = null;
    final group = [numberWords, familyWords, colorWords, phraseWords]
        .firstWhere((g) => g.contains(current));
    final wrong = distractors
        .where((w) => w.en != current.en && group.contains(w))
        .toList()
      ..shuffle(_random);
    options = [current, ...wrong.take(3)]..shuffle(_random);
  }

  void choose(Word word) {
    if (isFinished || selected != null) return;
    selected = word;
    if (word.en == current.en) {
      score++;
      correct.add(current.en);
    } else {
      missed.add(current.en);
    }
  }

  void next() {
    if (isFinished || selected == null) return;
    index++;
    _prepare();
  }
}
