// Basic smoke test for the profile app.

import 'package:flutter_test/flutter_test.dart';

import 'package:ssw3401lab/main.dart';

void main() {
  testWidgets('Profile page shows name and student tag', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('ZHAO FANGXUAN'), findsOneWidget);
    expect(find.text('Student'), findsOneWidget);
  });
}
