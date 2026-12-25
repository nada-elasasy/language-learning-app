import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';
import 'package:toku/models/number.dart';

class FamilyMeberspage extends StatelessWidget {
  const FamilyMeberspage({Key? key}) : super(key: key);

  // [image, sound, english, japanese]
  static const List<List<String>> _family = [
    ['father', 'father', 'Father', 'Chichi'],
    ['mother', 'mother', 'Mother', 'Haha'],
    ['son', 'son', 'Son', 'Musuko'],
    ['daughter', 'daughter', 'Daughter', 'Musume'],
    ['grandfather', 'grand father', 'Grandfather', 'Ojiisan'],
    ['grandmother', 'grand mother', 'Grandmother', 'Obaasan'],
    ['older_brother', 'older bother', 'Older brother', 'Ani'],
    ['older_sister', 'older sister', 'Older sister', 'Ane'],
    ['younger_brother', 'younger brohter', 'Younger brother', 'Otouto'],
    ['younger_sister', 'younger sister', 'Younger sister', 'Imouto'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Family Members'),
        backgroundColor: const Color(0xFF41260A),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _family.length,
        itemBuilder: (context, index) {
          final member = _family[index];
          return Item(
            color: const Color(0xFF558B37),
            item: ItemModel(
              image: 'assets/images/family_members/family_${member[0]}.png',
              sound: 'sounds/family_members/${member[1]}.wav',
              enName: member[2],
              jpName: member[3],
            ),
          );
        },
      ),
    );
  }
}
