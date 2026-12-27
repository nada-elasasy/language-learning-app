import 'package:flutter/material.dart';
import 'package:toku/components/category_item.dart';
import 'package:toku/data/words.dart';
import 'package:toku/logic/progress.dart';
import 'package:toku/models/word.dart';
import 'package:toku/screens/hiragana_page.dart';
import 'package:toku/screens/quiz_page.dart';
import 'package:toku/screens/review_page.dart';
import 'package:toku/screens/word_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Progress _progress = const Progress();

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final progress = await Progress.load();
    if (mounted) setState(() => _progress = progress);
  }

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    await _reload();
  }

  Widget _category(String text, Color color, Widget page) =>
      Category(text: text, color: color, onTap: () => _open(page));

  Widget _list(String title, Color color, List<Word> words) => _category(
      title, color, WordListPage(title: title, words: words, color: color));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toku')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              '🔥 Streak: ${_progress.streak}    🏆 Best: ${_progress.best}%',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ),
          _list('Numbers', const Color(0xFFB35F00), numberWords),
          _list('Family Members', const Color(0xFF3A7000), familyWords),
          _list('Colors', const Color(0xFF9E0D70), colorWords),
          _list('Phrases', const Color(0xFF00696F), phraseWords),
          _category(
              'Hiragana', const Color(0xFF6D4C9F), const HiraganaPage()),
          _category('Quiz', const Color(0xFF3F51B5), const QuizPage()),
          _category('Review', const Color(0xFF8E3B46), const ReviewPage()),
        ],
      ),
    );
  }
}
