import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  const Category({Key? key, required this.text, this.color, this.onTap})
      : super(key: key);

  final String text;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 100,
          width: double.infinity,
          padding: const EdgeInsets.only(left: 16),
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            style: const TextStyle(fontSize: 22, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
