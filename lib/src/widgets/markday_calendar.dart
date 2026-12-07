import '../date_utils.dart';
import '../material.dart';
import 'month_grid.dart';
import 'month_header.dart';

class MarkdayCalendar extends StatefulWidget {
  const MarkdayCalendar({super.key, this.initialMonth});

  /// Defaults to the current month.
  final DateTime? initialMonth;

  @override
  State<MarkdayCalendar> createState() => _MarkdayCalendarState();
}

class _MarkdayCalendarState extends State<MarkdayCalendar> {
  late DateTime _month = firstOfMonth(widget.initialMonth ?? DateTime.now());

  void _showMonth(int offset) {
    setState(() => _month = addMonths(_month, offset));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MonthHeader(
          month: _month,
          onPrevious: () => _showMonth(-1),
          onNext: () => _showMonth(1),
        ),
        MonthGrid(month: _month, today: DateTime.now()),
      ],
    );
  }
}
