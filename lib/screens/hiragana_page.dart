import 'package:flutter/material.dart';
import 'package:toku/data/hiragana.dart';

class HiraganaPage extends StatelessWidget {
  const HiraganaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hiragana')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 90,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: hiragana.length,
        itemBuilder: (context, index) => Card(
          margin: EdgeInsets.zero,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(hiragana[index][0], style: const TextStyle(fontSize: 30)),
              Text(hiragana[index][1]),
            ],
          ),
        ),
      ),
    );
  }
}
