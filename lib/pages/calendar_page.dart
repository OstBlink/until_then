import 'package:flutter/material.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  // показываемый месяц (храним как первый день месяца)
  DateTime _monthUtc = DateTime.utc(DateTime.now().year, DateTime.now().month, 1);

  static const _weekdayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  void _prevMonth() {
    setState(() {
      _monthUtc = DateTime.utc(_monthUtc.year, _monthUtc.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _monthUtc = DateTime.utc(_monthUtc.year, _monthUtc.month + 1, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // "сегодня" в UTC, обнулённый до дня
    final nowDayUtc = _dayUtc(DateTime.now().toUtc());

    final days = _buildMonthGrid(_monthUtc); // 42 даты

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Header: год/месяц + стрелки
          Row(
            children: [
              IconButton(
                onPressed: _prevMonth,
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    _monthTitle(_monthUtc),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              IconButton(
                onPressed: _nextMonth,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Weekday labels
          Row(
            children: [
              for (final w in _weekdayLabels)
                Expanded(
                  child: Center(
                    child: Text(
                      w,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 8),

          // Grid 6x7
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 42,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
              ),
              itemBuilder: (context, index) {
                final d = days[index];
                final isFifth = d.day == 5;

                final inThisMonth = d.month == _monthUtc.month && d.year == _monthUtc.year;
                final isPast = _dayUtc(d).isBefore(nowDayUtc);
                final isToday = _dayUtc(d) == nowDayUtc;

                Color bg = scheme.surfaceContainerLowest;
                if (isPast)  bg = scheme.surfaceContainer;
                if (isFifth) bg = scheme.secondaryContainer;
                if (isToday) bg = scheme.primaryContainer;
                final textColor = inThisMonth ? scheme.onSurface : scheme.onSurface.withAlpha(50);


                return Padding(
                  padding: const EdgeInsets.all(4),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: bg,
                      border: isToday ? Border.all(color: scheme.primary, width: 2) : null,
                    ),
                    child: Center(
                      child: Text(
                        '${d.day}',
                        style: TextStyle(color: textColor),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ---------- helpers ----------

  // Обнуляем до дня (UTC)
  DateTime _dayUtc(DateTime dtUtc) => DateTime.utc(dtUtc.year, dtUtc.month, dtUtc.day);

  // Заголовок "July 2026" (можешь заменить на русские названия)
  String _monthTitle(DateTime monthUtc) {
    const names = [
      'January','February','March','April','May','June',
      'July','August','September','October','November','December'
    ];
    return '${names[monthUtc.month - 1]} ${monthUtc.year}';
  }

  // Генерируем 42 даты (6 недель) начиная с понедельника
  List<DateTime> _buildMonthGrid(DateTime monthUtc) {
    final first = DateTime.utc(monthUtc.year, monthUtc.month, 1);
    final startOffset = first.weekday - DateTime.monday; // 0..6
    final gridStart = first.subtract(Duration(days: startOffset));

    return List.generate(42, (i) => DateTime.utc(
      gridStart.year,
      gridStart.month,
      gridStart.day + i,
    ));
  }
}
