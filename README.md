# markday

A Flutter month calendar that puts a coloured dot under each day that has events, such as tests, online assessments and interviews.

[Try the example in your browser](https://imgiitroorkee.github.io/markday/)

## Usage

```yaml
dependencies:
  markday:
    git: https://github.com/IMGIITRoorkee/markday
```

```dart
import 'package:markday/markday.dart';

MarkdayCalendar(
  events: [
    MarkdayEvent(
      title: 'Online assessment',
      date: DateTime(2026, 12, 18, 18),
      color: Colors.indigo,
    ),
  ],
  onDaySelected: (day, events) {
    // show the day's events
  },
)
```

Requires Flutter 3.24 or newer.

## Contributing

markday is part of MergeFest by IMG, IIT Roorkee. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT
