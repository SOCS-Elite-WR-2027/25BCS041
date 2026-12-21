import 'package:flutter_test/flutter_test.dart';

import 'package:calm_campus/app.dart';

void main() {
  testWidgets('App renders CalmCampus shell', (WidgetTester tester) async {
    await tester.pumpWidget(const CalmCampusApp());
    expect(find.text('CalmCampus'), findsWidgets);
  });
}
