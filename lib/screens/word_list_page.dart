import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';
import 'package:toku/models/word.dart';

class WordListPage extends StatelessWidget {
  const WordListPage({
    super.key,
    required this.title,
    required this.words,
    required this.color,
  });

  final String title;
  final List<Word> words;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.builder(
        itemCount: words.length,
        itemBuilder: (context, index) =>
            Item(word: words[index], color: color),
      ),
    );
  }
}
