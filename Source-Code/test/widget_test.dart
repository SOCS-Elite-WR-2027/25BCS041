import 'package:flutter_test/flutter_test.dart';

import 'package:calm_campus/app.dart';

void main() {
  testWidgets('App renders CalmCampus shell with bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const CalmCampusApp());

    expect(find.text('CalmCampus'), findsWidgets);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Book'), findsWidgets);
    expect(find.text('Check-In'), findsWidgets);
    expect(find.text('Library'), findsWidgets);
    expect(find.text('Privacy'), findsWidgets);
    expect(find.text('Welcome to CalmCampus'), findsOneWidget);
  });
}
