import 'package:flutter_test/flutter_test.dart';
import 'package:markday/markday.dart';
import 'package:markday/src/material.dart';
import 'package:markday/src/widgets/event_markers.dart';

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('shows the initial month and moves between months',
      (tester) async {
    await tester.pumpWidget(
      wrap(MarkdayCalendar(initialMonth: DateTime(2026, 12))),
    );
    expect(find.text('December 2026'), findsOneWidget);

    await tester.tap(find.byTooltip('Next month'));
    await tester.pump();
    expect(find.text('January 2027'), findsOneWidget);

    await tester.tap(find.byTooltip('Previous month'));
    await tester.tap(find.byTooltip('Previous month'));
    await tester.pump();
    expect(find.text('November 2026'), findsOneWidget);
  });

  testWidgets('puts a dot under each event, at most three per day',
      (tester) async {
    await tester.pumpWidget(
      wrap(MarkdayCalendar(
        initialMonth: DateTime(2026, 12),
        events: [
          MarkdayEvent(title: 'OA', date: DateTime(2026, 12, 10, 9)),
          MarkdayEvent(title: 'Test', date: DateTime(2026, 12, 10, 14)),
          for (var i = 0; i < 4; i++)
            MarkdayEvent(title: 'Interview $i', date: DateTime(2026, 12, 20)),
          // Not in the December grid, which ends on 3 January.
          MarkdayEvent(title: 'Later', date: DateTime(2027, 1, 5)),
        ],
      )),
    );

    // Two dots on the 10th, and three (not four) on the 20th.
    expect(find.byType(MarkerDot), findsNWidgets(5));
  });

  testWidgets('tapping a day selects it and reports its events',
      (tester) async {
    DateTime? tappedDay;
    List<MarkdayEvent>? tappedEvents;

    await tester.pumpWidget(
      wrap(MarkdayCalendar(
        initialMonth: DateTime(2026, 12),
        events: [
          MarkdayEvent(title: 'OA', date: DateTime(2026, 12, 10, 9)),
          MarkdayEvent(title: 'Test', date: DateTime(2026, 12, 11)),
        ],
        onDaySelected: (day, events) {
          tappedDay = day;
          tappedEvents = events;
        },
      )),
    );

    await tester.tap(find.text('10'));
    await tester.pump();

    expect(tappedDay, DateTime(2026, 12, 10));
    expect(tappedEvents!.map((e) => e.title), ['OA']);
  });
}
