import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:calm_campus/app.dart';
import 'package:calm_campus/data/models/mood_entry.dart';
import 'package:calm_campus/data/storage/in_memory_store.dart';

void main() {
  testWidgets('Mood check-in saves, displays, and deletes an entry', (WidgetTester tester) async {
    await tester.pumpWidget(CalmCampusApp(store: InMemoryStore()));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(NavigationDestination, 'Check-In'));
    await tester.pumpAndSettle();

    expect(find.text('Mood check-in'), findsWidgets);

    await tester.tap(find.text('Good'));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Calm'));
    await tester.drag(find.byType(ListView).first, const Offset(0, -420));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(TextField));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Felt focused after a walk.');
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Save check-in'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save check-in'));
    await tester.pumpAndSettle();

    await tester.fling(find.byType(ListView).first, const Offset(0, -1200), 2000);
    await tester.pumpAndSettle();

    expect(find.text('Recent check-ins'), findsOneWidget);
    expect(find.textContaining('Felt focused after a walk.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    await tester.fling(find.byType(ListView).first, const Offset(0, -1200), 2000);
    await tester.pumpAndSettle();

    expect(find.text('No check-ins yet. Save your first mood above.'), findsOneWidget);
  });

  test('MoodEntry JSON round-trip preserves tags and note', () {
    final original = MoodEntry.create(
      score: 4,
      moodLabel: 'Good',
      tags: const ['Calm', 'Focused'],
      note: 'A quiet break helped.',
      id: 'mood_test',
      createdAt: DateTime(2026, 12, 22, 9, 15),
    );

    final restored = MoodEntry.fromJson(original.toJson());

    expect(restored.score, 4);
    expect(restored.tags, ['Calm', 'Focused']);
    expect(restored.note, 'A quiet break helped.');
    expect(restored.createdAt, DateTime(2026, 12, 22, 9, 15));
  });
}
