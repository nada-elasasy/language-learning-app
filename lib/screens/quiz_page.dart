import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // english: sound
  static const Map<String, String> _words = {
    'One': 'numbers/number_one_sound.mp3',
    'Two': 'numbers/number_two_sound.mp3',
    'Three': 'numbers/number_three_sound.mp3',
    'Four': 'numbers/number_four_sound.mp3',
    'Five': 'numbers/number_five_sound.mp3',
    'Black': 'colors/black.wav',
    'Red': 'colors/red.wav',
    'Green': 'colors/green.wav',
    'White': 'colors/white.wav',
    'Father': 'family_members/father.wav',
    'Mother': 'family_members/mother.wav',
    'Son': 'family_members/son.wav',
    'Daughter': 'family_members/daughter.wav',
  };

  static const int _total = 10;

  final AudioPlayer _player = AudioPlayer();
  List<String> _questions = [];
  List<String> _options = [];
  String? _selected;
  int _index = 0;
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _start() {
    _questions = (_words.keys.toList()..shuffle()).take(_total).toList();
    _index = 0;
    _score = 0;
    _prepare();
  }

  void _prepare() {
    _selected = null;
    final answer = _questions[_index];
    final wrong = _words.keys.where((w) => w != answer).toList()..shuffle();
    _options = [answer, ...wrong.take(3)]..shuffle();
  }

  Future<void> _play() async {
    await _player.stop();
    await _player.play(AssetSource('sounds/${_words[_questions[_index]]}'));
  }

  void _choose(String option) {
    if (_selected != null) return;
    setState(() {
      _selected = option;
      if (option == _questions[_index]) _score++;
    });
  }

  void _next() {
    setState(() {
      _index++;
      if (_index < _total) _prepare();
    });
  }

  Color? _colorFor(String option) {
    if (_selected == null) return null;
    if (option == _questions[_index]) return Colors.green;
    if (option == _selected) return Colors.red;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        backgroundColor: const Color(0xFF41260A),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: _index == _total ? _result() : _question(),
      ),
    );
  }

  Widget _result() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Score: $_score / $_total',
              style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => setState(_start),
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
        Text('Question ${_index + 1} of $_total'),
        const SizedBox(height: 24),
        IconButton(
          iconSize: 80,
          onPressed: _play,
          icon: const Icon(Icons.volume_up),
        ),
        const SizedBox(height: 24),
        for (final option in _options)
          Card(
            color: _colorFor(option),
            child: ListTile(
              title: Text(option, textAlign: TextAlign.center),
              onTap: () => _choose(option),
            ),
          ),
        const Spacer(),
        if (_selected != null)
          ElevatedButton(onPressed: _next, child: const Text('Next')),
      ],
    );
  }
}
