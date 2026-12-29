import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toku/data/words.dart';
import 'package:toku/screens/quiz_page.dart';
import 'package:toku/screens/review_page.dart';

void main() {
  testWidgets('quiz shows Next after an answer', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuizPage()));
    expect(find.text('Next'), findsNothing);

    await tester.tap(find.byType(ListTile).first);
    await tester.pump();

    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('review shows an empty message', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MaterialApp(home: ReviewPage()));
    await tester.pumpAndSettle();

    expect(find.text('No words to review.'), findsOneWidget);
  });

  testWidgets('review lists missed words', (tester) async {
    SharedPreferences.setMockInitialValues({
      'missed': [numberWords.first.en],
    });
    await tester.pumpWidget(const MaterialApp(home: ReviewPage()));
    await tester.pumpAndSettle();

    expect(find.text(numberWords.first.en), findsOneWidget);
    expect(find.text('Practice these words'), findsOneWidget);
  });
}
