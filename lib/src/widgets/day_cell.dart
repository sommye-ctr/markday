import '../material.dart';

class DayCell extends StatelessWidget {
  const DayCell({
    super.key,
    required this.day,
    required this.isOutsideMonth,
    required this.isToday,
  });

  final DateTime day;
  final bool isOutsideMonth;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: isToday
            ? BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colors.primary),
              )
            : null,
        child: Text(
          '${day.day}',
          style: TextStyle(
            color: isOutsideMonth ? colors.outline : colors.onSurface,
          ),
        ),
      ),
    );
  }
}
