import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku/data/words.dart';
import 'package:toku/logic/progress.dart';
import 'package:toku/logic/quiz_session.dart';
import 'package:toku/models/word.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key, this.pool = allWords});

  final List<Word> pool;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  AudioPlayer? _player;
  late QuizSession _quiz = _newQuiz();

  QuizSession _newQuiz() =>
      QuizSession(pool: widget.pool, distractors: allWords);

  @override
  void dispose() {
    _player?.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    final player = _player ??= AudioPlayer();
    await player.stop();
    await player.play(AssetSource(_quiz.current.sound));
  }

  void _next() {
    setState(_quiz.next);
    if (_quiz.isFinished) {
      Progress.saveQuiz(
        percent: identical(widget.pool, allWords)
            ? (_quiz.score * 100 / _quiz.questions.length).round()
            : 0,
        missed: _quiz.missed,
        correct: _quiz.correct,
      );
    }
  }

  Color? _colorFor(Word option) {
    if (_quiz.selected == null) return null;
    if (option.en == _quiz.current.en) return Colors.green.shade300;
    if (option.en == _quiz.selected!.en) return Colors.red.shade300;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: _quiz.isFinished ? _result() : _question(),
        ),
      ),
    );
  }

  Widget _result() {
    return Center(
      child: Column(
        children: [
          Text('Score: ${_quiz.score} / ${_quiz.questions.length}',
              style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => setState(() => _quiz = _newQuiz()),
            child: const Text('Play again'),
          ),
        ],
      ),
    );
  }

  Widget _question() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Question ${_quiz.index + 1} of ${_quiz.questions.length}'),
        const SizedBox(height: 16),
        IconButton(
          iconSize: 80,
          tooltip: 'Play word',
          onPressed: _play,
          icon: const Icon(Icons.volume_up),
        ),
        if (_quiz.selected != null)
          Text('${_quiz.current.ja}  ${_quiz.current.kana}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 16),
        for (final option in _quiz.options)
          Card(
            color: _colorFor(option),
            child: ListTile(
              title: Text(option.en, textAlign: TextAlign.center),
              onTap: () => setState(() => _quiz.choose(option)),
            ),
          ),
        const SizedBox(height: 16),
        if (_quiz.selected != null)
          ElevatedButton(onPressed: _next, child: const Text('Next')),
      ],
    );
  }
}
