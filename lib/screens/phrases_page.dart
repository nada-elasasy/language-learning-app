import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';
import 'package:toku/models/number.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({Key? key}) : super(key: key);

  static const List<List<String>> _phrases = [
    ['are_you_coming', 'Are you coming?', 'Kimasu ka?'],
    [
      'dont_forget_to_subscribe',
      "Don't forget to subscribe",
      'Touroku o wasurenaide'
    ],
    ['how_are_you_feeling', 'How are you feeling?', 'Kibun wa dou desu ka?'],
    ['i_love_anime', 'I love anime', 'Anime ga daisuki desu'],
    [
      'i_love_programming',
      'I love programming',
      'Puroguramingu ga daisuki desu'
    ],
    [
      'programming_is_easy',
      'Programming is easy',
      'Puroguramingu wa kantan desu'
    ],
    ['what_is_your_name', 'What is your name?', 'O-namae wa nan desu ka?'],
    ['where_are_you_going', 'Where are you going?', 'Doko ni ikimasu ka?'],
    ['yes_im_coming', "Yes, I'm coming", 'Hai, ikimasu'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phrases'),
        backgroundColor: const Color(0xFF301F08),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _phrases.length,
        itemBuilder: (context, index) {
          final phrase = _phrases[index];
          return Item(
            color: const Color(0xFF50ADC7),
            item: ItemModel(
              enName: phrase[1],
              jpName: phrase[2],
              sound: 'sounds/phrases/${phrase[0]}.wav',
            ),
          );
        },
      ),
    );
  }
}
