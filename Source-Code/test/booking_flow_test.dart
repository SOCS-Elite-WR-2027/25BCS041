import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:calm_campus/app.dart';
import 'package:calm_campus/data/models/session_request.dart';
import 'package:calm_campus/data/storage/in_memory_store.dart';

void main() {
  testWidgets('Anonymous booking flow saves a request and shows its reference code', (WidgetTester tester) async {
    await tester.pumpWidget(CalmCampusApp(store: InMemoryStore()));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(NavigationDestination, 'Book'));
    await tester.pumpAndSettle();

    expect(find.text('Anonymous booking'), findsOneWidget);

    final bookButton = find.widgetWithText(TextButton, 'Book').first;
    await tester.ensureVisible(bookButton);
    await tester.pumpAndSettle();
    await tester.tap(bookButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.text('Request an anonymous session'), findsOneWidget);
    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Submit discreet request'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Submit discreet request'));
    await tester.pumpAndSettle();

    expect(find.text('Request sent'), findsOneWidget);
    expect(find.textContaining(RegExp(r'CC-\d{4}')), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Done'));
    await tester.pumpAndSettle();

    await tester.fling(find.byType(ListView).first, const Offset(0, -900), 2000);
    await tester.pumpAndSettle();

    expect(find.text('My Requests (1)'), findsOneWidget);
    expect(find.text('Request pending'), findsOneWidget);
  });

  test('SessionRequest JSON round-trip preserves discreet labels', () {
    final original = SessionRequest(
      id: 'req_test',
      referenceCode: 'CC-4829',
      counsellorId: 'c1',
      counsellorName: 'Dr. Ananya Rao',
      aliasCode: 'Quiet Fern #482',
      sessionMode: 'Video',
      topic: 'Stress',
      timeSlotLabel: 'Today 4:30 PM',
      optionalNote: '',
      status: RequestStatus.requested,
      createdAt: DateTime(2026, 12, 22, 18, 30),
      isDiscreetLabel: true,
    );

    final restored = SessionRequest.fromJson(original.toJson());

    expect(restored.referenceCode, 'CC-4829');
    expect(restored.statusLabel, 'Appointment pending');
    expect(restored.aliasCode, 'Quiet Fern #482');
    expect(restored.createdAt, DateTime(2026, 12, 22, 18, 30));
  });
}
