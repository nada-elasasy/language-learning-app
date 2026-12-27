import 'package:flutter/material.dart';
import 'package:toku/components/item_info.dart';
import 'package:toku/models/word.dart';

class Item extends StatelessWidget {
  const Item({super.key, required this.word, required this.color});

  final Word word;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 100),
      margin: const EdgeInsets.only(bottom: 2),
      color: color,
      child: Row(
        children: [
          if (word.image != null)
            Container(
              width: 100,
              height: 100,
              color: const Color(0xFFFBDDBF),
              child: Image.asset(word.image!),
            ),
          Expanded(child: Iteminfo(word: word)),
        ],
      ),
    );
  }
}
