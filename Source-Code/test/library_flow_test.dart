import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:calm_campus/app.dart';
import 'package:calm_campus/data/storage/in_memory_store.dart';

void main() {
  testWidgets('Library search, bookmark, and detail flow works', (WidgetTester tester) async {
    await tester.pumpWidget(CalmCampusApp(store: InMemoryStore()));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(NavigationDestination, 'Library'));
    await tester.pumpAndSettle();

    expect(find.text('Resource library'), findsWidgets);
    expect(find.text('A 5-minute reset before class'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'sleep');
    await tester.pumpAndSettle();
    expect(find.text('Sleep hygiene that actually helps'), findsOneWidget);
    expect(find.text('A 5-minute reset before class'), findsNothing);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, 'Sleep'));
    await tester.pumpAndSettle();
    expect(find.text('Sleep hygiene that actually helps'), findsOneWidget);
    expect(find.text('A 5-minute reset before class'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.pumpAndSettle();

    final bookmark = find.descendant(
      of: find.widgetWithText(Card, 'A 5-minute reset before class'),
      matching: find.byIcon(Icons.bookmark_border),
    );
    await tester.tap(bookmark.first);
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilterChip, 'Saved'));
    await tester.pumpAndSettle();
    expect(find.text('A 5-minute reset before class'), findsOneWidget);

    await tester.tap(find.text('A 5-minute reset before class'));
    await tester.pumpAndSettle();

    expect(find.text('Key takeaways'), findsOneWidget);
    final timerFinder = find.text('Start 1-min timer');
    await tester.scrollUntilVisible(timerFinder, 300, scrollable: find.byType(Scrollable).last);
    await tester.pumpAndSettle();
    expect(find.text('Guided grounding / breathing'), findsOneWidget);
    expect(timerFinder, findsOneWidget);

    await tester.tap(timerFinder);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Pause'), findsOneWidget);
  });
}
