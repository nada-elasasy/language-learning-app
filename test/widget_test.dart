import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toku/main.dart';

void main() {
  testWidgets('home page shows the categories', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TokuApp());
    await tester.pumpAndSettle();

    expect(find.text('Toku'), findsOneWidget);
    expect(find.text('Numbers'), findsOneWidget);
    expect(find.text('Colors'), findsOneWidget);
  });
}
