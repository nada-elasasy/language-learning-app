import 'package:flutter/material.dart';
import 'package:toku/components/category_item.dart';
import 'package:toku/screens/family_mebers.dart';
import 'package:toku/screens/numbers_page.dart';
import 'package:toku/screens/phrases_page.dart';
import 'package:toku/screens/colors_page.dart';
import 'package:toku/screens/quiz_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toku'),
        backgroundColor: const Color(0xFF6B4226),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          Category(
            text: 'Numbers',
            color: const Color(0xFFEF9235),
            onTap: () => _open(context, const NumbersPage()),
          ),
          Category(
            text: 'Family Members',
            color: const Color(0xFF458B00),
            onTap: () => _open(context, const FamilyMeberspage()),
          ),
          Category(
            text: 'Colors',
            color: const Color(0xFF9E0D70),
            onTap: () => _open(context, const ColorsPage()),
          ),
          Category(
            text: 'Phrases',
            color: const Color(0xFF50E0EA),
            onTap: () => _open(context, const PhrasesPage()),
          ),
          Category(
            text: 'Quiz',
            color: const Color(0xFF3F51B5),
            onTap: () => _open(context, const QuizPage()),
          ),
        ],
      ),
    );
  }
}
