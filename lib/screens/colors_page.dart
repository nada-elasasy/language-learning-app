import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';
import 'package:toku/models/number.dart';

class ColorsPage extends StatelessWidget {
  const ColorsPage({Key? key}) : super(key: key);

  // [image, sound, english, japanese]
  static const List<List<String>> _colors = [
    ['color_black', 'black', 'Black', 'Kuro'],
    ['color_brown', 'brown', 'Brown', 'Chairo'],
    ['color_dusty_yellow', 'dusty yellow', 'Dusty yellow', 'Kusunda kiiro'],
    ['color_gray', 'gray', 'Gray', 'Haiiro'],
    ['color_green', 'green', 'Green', 'Midori'],
    ['color_red', 'red', 'Red', 'Aka'],
    ['color_white', 'white', 'White', 'Shiro'],
    ['yellow', 'yellow', 'Yellow', 'Kiiro'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Colors'),
        backgroundColor: const Color(0xFF41260A),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _colors.length,
        itemBuilder: (context, index) {
          final item = _colors[index];
          return Item(
            color: const Color(0xFF9E0D70),
            item: ItemModel(
              image: 'assets/images/colors/${item[0]}.png',
              sound: 'sounds/colors/${item[1]}.wav',
              enName: item[2],
              jpName: item[3],
            ),
          );
        },
      ),
    );
  }
}
