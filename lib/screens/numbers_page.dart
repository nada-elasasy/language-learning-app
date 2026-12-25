import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';
import 'package:toku/models/number.dart';

class NumbersPage extends StatelessWidget {
  const NumbersPage({Key? key}) : super(key: key);

  static const List<List<String>> _words = [
    ['one', 'ichi'],
    ['two', 'ni'],
    ['three', 'san'],
    ['four', 'shi'],
    ['five', 'go'],
    ['six', 'roku'],
    ['seven', 'nana'],
    ['eight', 'hachi'],
    ['nine', 'kyu'],
    ['ten', 'ju'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Numbers'),
        backgroundColor: const Color(0xFF41260A),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _words.length,
        itemBuilder: (context, index) {
          final en = _words[index][0];
          final jp = _words[index][1];
          return Item(
            color: const Color(0xFFEF9335),
            item: ItemModel(
              image: 'assets/images/numbers/number_$en.png',
              jpName: jp,
              enName: en,
              sound: 'sounds/numbers/number_${en}_sound.mp3',
            ),
          );
        },
      ),
    );
  }
}
