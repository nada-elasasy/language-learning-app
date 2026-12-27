import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  const Category({super.key, required this.text, this.color, this.onTap});

  final String text;
  final Color? color;
  final VoidCallback? onTap;

  static const Map<String, IconData> _icons = {
    'Numbers': Icons.looks_one,
    'Family Members': Icons.family_restroom,
    'Colors': Icons.palette,
    'Phrases': Icons.chat_bubble,
    'Quiz': Icons.quiz,
    'Hiragana': Icons.translate,
    'Review': Icons.replay,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: 110,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Icon(_icons[text], color: Colors.white, size: 40),
                const SizedBox(width: 20),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
