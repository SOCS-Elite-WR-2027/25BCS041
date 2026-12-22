import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:calm_campus/app.dart';
import 'package:calm_campus/data/storage/in_memory_store.dart';

Finder _aliasFinder() {
  return find.byWidgetPredicate(
    (widget) =>
        widget is Text &&
        RegExp(r'^[A-Z][a-z]+ [A-Z][a-z]+ #\d{3}$').hasMatch(widget.data ?? ''),
  );
}

void main() {
  testWidgets('Discreet mode shows neutral labels on Home', (WidgetTester tester) async {
    await tester.pumpWidget(CalmCampusApp(store: InMemoryStore()));
    await tester.pumpAndSettle();

    expect(find.text('Discreet labels are on'), findsNothing);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Privacy'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(SwitchListTile, 'Discreet Mode'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(NavigationDestination, 'Home'));
    await tester.pumpAndSettle();

    expect(find.text('Discreet labels are on'), findsOneWidget);
  });

  testWidgets('Clear local data removes saved mood and resets alias', (WidgetTester tester) async {
    await tester.pumpWidget(CalmCampusApp(store: InMemoryStore()));
    await tester.pumpAndSettle();

    // Create a mood entry through UI.
    await tester.tap(find.widgetWithText(NavigationDestination, 'Check-In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Good'));
    await tester.drag(find.byType(ListView).first, const Offset(0, -420));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Save check-in'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save check-in'));
    await tester.pumpAndSettle();

    // Capture alias then clear data from Privacy.
    await tester.tap(find.widgetWithText(NavigationDestination, 'Privacy'));
    await tester.pumpAndSettle();
    expect(_aliasFinder(), findsOneWidget);
    final oldAlias = (tester.widget<Text>(_aliasFinder())).data;

    final clearTile = find.text('Clear all local data');
    await tester.scrollUntilVisible(clearTile, 300, scrollable: find.byType(Scrollable).last);
    await tester.pumpAndSettle();
    await tester.tap(clearTile);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Clear data'));
    await tester.pumpAndSettle();

    // Re-open Privacy to ensure top of screen is visible, then confirm alias changed.
    await tester.tap(find.widgetWithText(NavigationDestination, 'Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(NavigationDestination, 'Privacy'));
    await tester.pumpAndSettle();
    expect(_aliasFinder(), findsOneWidget);
    final newAlias = (tester.widget<Text>(_aliasFinder())).data;
    expect(newAlias, isNot(oldAlias));

    // Mood history should be cleared.
    await tester.tap(find.widgetWithText(NavigationDestination, 'Check-In'));
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.text('No check-ins yet. Save your first mood above.'),
      find.byType(ListView).first,
      const Offset(0, -300),
    );
    expect(find.text('No check-ins yet. Save your first mood above.'), findsOneWidget);
  });
}
