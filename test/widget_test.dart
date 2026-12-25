import 'package:flutter_test/flutter_test.dart';
import 'package:toku/main.dart';

void main() {
  testWidgets('home page shows the categories', (tester) async {
    await tester.pumpWidget(const TokuApp());

    expect(find.text('Toku'), findsOneWidget);
    expect(find.text('Numbers'), findsOneWidget);
    expect(find.text('Colors'), findsOneWidget);
  });
}
