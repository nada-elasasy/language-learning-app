import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';
import 'package:toku/data/words.dart';
import 'package:toku/logic/progress.dart';
import 'package:toku/screens/quiz_page.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  late Future<Progress> _progress = Progress.load();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review')),
      body: FutureBuilder<Progress>(
        future: _progress,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final words = allWords
              .where((w) => snapshot.data!.missed.contains(w.en))
              .toList();
          if (words.isEmpty) {
            return const Center(child: Text('No words to review.'));
          }
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: words.length,
                  itemBuilder: (context, index) => Item(
                      word: words[index], color: const Color(0xFF8E3B46)),
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: ElevatedButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => QuizPage(pool: words)),
                      );
                      if (mounted) {
                        setState(() => _progress = Progress.load());
                      }
                    },
                    child: const Text('Practice these words'),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
