import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF46322B);
  static const Color background = Color(0xFFFEF6DB);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      );
}
