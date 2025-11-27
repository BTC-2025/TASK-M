import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Event model for calendar
class CalendarEvent {
  final String title;
  final Color color;
  final bool isCustom;

  CalendarEvent({
    required this.title,
    this.color = Colors.blue,
    this.isCustom = false,
  });
}

// Festival data
final Map<DateTime, List<CalendarEvent>> festivalEvents = {
  // 🌏 Global / Common Festivals
  DateTime(DateTime.now().year, 1, 1): [
    CalendarEvent(title: "New Year's Day", color: Colors.red),
  ],
  DateTime(DateTime.now().year, 2, 14): [
    CalendarEvent(title: "Valentine's Day", color: Colors.pink),
  ],
  DateTime(DateTime.now().year, 10, 31): [
    CalendarEvent(title: "Halloween", color: Colors.orange),
  ],
  DateTime(DateTime.now().year, 11, 28): [
    CalendarEvent(title: "Thanksgiving", color: Colors.brown),
  ],
  DateTime(DateTime.now().year, 12, 25): [
    CalendarEvent(title: "Christmas", color: Colors.green),
  ],
  DateTime(DateTime.now().year, 7, 4): [
    CalendarEvent(title: "Independence Day (USA)", color: Colors.blue),
  ],
  // 🛕 Tamil Festivals
  DateTime(DateTime.now().year, 1, 14): [
    CalendarEvent(title: "Pongal", color: Colors.orange),
  ],
  DateTime(DateTime.now().year, 1, 15): [
    CalendarEvent(title: "Mattu Pongal", color: Colors.red),
  ],
  DateTime(DateTime.now().year, 1, 16): [
    CalendarEvent(title: "Kaanum Pongal", color: Colors.green),
  ],
  DateTime(DateTime.now().year, 1, 25): [
    CalendarEvent(title: "Thaipoosam", color: Colors.deepPurple),
  ],
  DateTime(DateTime.now().year, 4, 14): [
    CalendarEvent(title: "Tamil New Year", color: Colors.purple),
  ],
  DateTime(DateTime.now().year, 5, 9): [
    CalendarEvent(title: "Chitra Pournami", color: Colors.blue),
  ],
  DateTime(DateTime.now().year, 6, 21): [
    CalendarEvent(title: "Aadi Perukku", color: Colors.teal),
  ],
  DateTime(DateTime.now().year, 7, 17): [
    CalendarEvent(title: "Guru Purnima", color: Colors.amber),
  ],
  DateTime(DateTime.now().year, 8, 17): [
    CalendarEvent(title: "Aadi Amavasai", color: Colors.tealAccent),
  ],
  DateTime(DateTime.now().year, 9, 1): [
    CalendarEvent(title: "Vinayagar Chaturthi", color: Colors.deepOrange),
  ],
  DateTime(DateTime.now().year, 9, 17): [
    CalendarEvent(title: "Navaratri Begins", color: Colors.pinkAccent),
  ],
  DateTime(DateTime.now().year, 10, 2): [
    CalendarEvent(title: "Ayudha Pooja", color: Colors.indigo),
  ],
  DateTime(DateTime.now().year, 10, 3): [
    CalendarEvent(title: "Vijayadasami", color: Colors.pink),
  ],
  DateTime(DateTime.now().year, 10, 20): [
    CalendarEvent(title: "Deepavali", color: Colors.yellow),
  ],
  DateTime(DateTime.now().year, 11, 12): [
    CalendarEvent(title: "Karthigai Deepam", color: Colors.orangeAccent),
  ],
  DateTime(DateTime.now().year, 12, 25): [
    CalendarEvent(title: "Christmas", color: Colors.red),
  ],
  // 🇮🇳 Indian Government Holidays
  DateTime(DateTime.now().year, 1, 26): [
    CalendarEvent(title: "Republic Day", color: Colors.green),
  ],
  DateTime(DateTime.now().year, 3, 29): [
    CalendarEvent(title: "Holi", color: Colors.pinkAccent),
  ],
  DateTime(DateTime.now().year, 8, 15): [
    CalendarEvent(title: "Independence Day (India)", color: Colors.blue),
  ],
  DateTime(DateTime.now().year, 10, 2): [
    CalendarEvent(title: "Gandhi Jayanti", color: Colors.orange),
  ],
  DateTime(DateTime.now().year, 11, 1): [
    CalendarEvent(title: "Diwali Holiday (Govt)", color: Colors.yellowAccent),
  ],
  DateTime(DateTime.now().year, 12, 25): [
    CalendarEvent(title: "Christmas (Govt)", color: Colors.redAccent),
  ],
  // 🎉 Special Days (not public holidays)
  DateTime(DateTime.now().year, 9, 5): [
    CalendarEvent(title: "Teachers' Day", color: Colors.purpleAccent),
  ],
  DateTime(DateTime.now().year, 11, 14): [
    CalendarEvent(title: "Children's Day", color: Colors.lightBlue),
  ],
  DateTime(DateTime.now().year, 2, 21): [
    CalendarEvent(
      title: "International Mother Language Day",
      color: Colors.pink,
    ),
  ],
  DateTime(DateTime.now().year, 3, 8): [
    CalendarEvent(title: "International Women's Day", color: Colors.pinkAccent),
  ],
  DateTime(DateTime.now().year, 6, 5): [
    CalendarEvent(title: "World Environment Day", color: Colors.greenAccent),
  ],
};

// Centralized theme config
class CalendarTheme {
  static const Color shadowColor = Colors.black;
  static const double shadowOpacity = 0.1;
  static const double shadowBlurRadius = 22.0;
  static const Offset shadowOffset = Offset(0, 12);
  static const Color weekendTextColor = Colors.blueGrey;
  static const Color weekendBackground = Colors.grey;
  static const double weekendOpacity = 0.05;
  static const Color dividerColor = Colors.grey;
  static const double dividerOpacity = 0.3;
}

class CalendarWidget extends StatefulWidget {
  @override
  _CalendarWidgetState createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  DateTime _selectedDay = DateTime.now();

  // Custom events map using CalendarEvent objects
  Map<DateTime, List<CalendarEvent>> _customEvents = {};

  @override
  void initState() {
    super.initState();
    // Initialize with sample events
    _initializeSampleEvents();
  }

  void _initializeSampleEvents() {
    final today = DateTime.now();
    setState(() {
      _customEvents[today] = [
        CalendarEvent(title: 'Meeting', color: Colors.blue, isCustom: true),
        CalendarEvent(title: 'Workout', color: Colors.green, isCustom: true),
        CalendarEvent(title: 'Call Mom', color: Colors.orange, isCustom: true),
      ];
    });
  }

  List<CalendarEvent> _getEventsForDay(DateTime day) {
    final normalizedDate = DateTime(day.year, day.month, day.day);

    // Check custom events first
    if (_customEvents.containsKey(normalizedDate)) {
      return _customEvents[normalizedDate]!;
    }

    // Check festival events
    if (festivalEvents.containsKey(normalizedDate)) {
      return festivalEvents[normalizedDate]!;
    }

    return [];
  }

  void _onDateSelected(DateTime date) {
    setState(() {
      _selectedDay = date;
    });
  }

  void _onDayLongPress(DateTime date) {
    final events = _getEventsForDay(date);
    if (events.isNotEmpty) {
      _showDateEventsDialog(date, events);
    }
  }

  void _showDateEventsDialog(DateTime date, List<CalendarEvent> events) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          DateFormat('MMMM d, yyyy').format(date),
          style: TextStyle(color: Colors.blue),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: events
              .map(
                (event) => ListTile(
                  leading: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: event.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  title: Text(
                    event.title,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
              )
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Use your custom calendar instead of TableCalendar
        MyCalendar(
          onDateSelected: _onDateSelected,
          primaryColor: Colors.blueAccent,
          events: _customEvents,
          onDayLongPress: _onDayLongPress,
        ),
        const SizedBox(height: 16.0),

        // Events list for selected day
        Expanded(
          child: _selectedDay == null
              ? Center(
                  child: Text(
                    'Select a day',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                )
              : _buildEventsList(),
        ),
      ],
    );
  }

  Widget _buildEventsList() {
    final events = _getEventsForDay(_selectedDay);

    if (events.isEmpty) {
      return Center(
        child: Text(
          'No events for selected day',
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: ListTile(
            leading: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: event.color,
                shape: BoxShape.circle,
              ),
            ),
            title: Text(event.title),
            subtitle: event.isCustom
                ? Text('Custom Event', style: TextStyle(fontSize: 12))
                : Text('Festival', style: TextStyle(fontSize: 12)),
            trailing: Icon(Icons.circle, size: 12, color: event.color),
          ),
        );
      },
    );
  }
}

// Your Custom Calendar Widget
class MyCalendar extends StatefulWidget {
  final Function(DateTime) onDateSelected;
  final Color primaryColor;
  final Map<DateTime, List<CalendarEvent>>? events;
  final Function(DateTime)? onDayLongPress;

  const MyCalendar({
    required this.onDateSelected,
    this.primaryColor = Colors.blue,
    this.events,
    this.onDayLongPress,
    super.key,
  });

  @override
  _MyCalendarState createState() => _MyCalendarState();
}

class _MyCalendarState extends State<MyCalendar> {
  DateTime _selectedDate = DateTime.now();
  bool _showYearPicker = false;
  bool _showMonthPicker = false;
  int _yearPage = 0;

  // Custom events added by user
  Map<DateTime, List<CalendarEvent>> _customEvents = {};

  // Cached all events
  Map<DateTime, List<CalendarEvent>>? _cachedAllEvents;

  @override
  void initState() {
    super.initState();
    _cachedAllEvents = _computeAllEvents();
  }

  void _showFestivalDialog(BuildContext context, DateTime date) {
    final dateEvents = _getEventsForDate(date);
    if (dateEvents.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            DateFormat('MMMM d, yyyy').format(date),
            style: TextStyle(color: widget.primaryColor),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: dateEvents
                .map(
                  (event) => ListTile(
                    leading: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: event.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    title: Text(
                      event.title,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                )
                .toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Close',
                style: TextStyle(color: widget.primaryColor),
              ),
            ),
          ],
        ),
      );
    }
  }

  void _showAddEventDialog(BuildContext context) {
    final TextEditingController eventController = TextEditingController();
    Color selectedColor = widget.primaryColor;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(
              'Add Event for ${DateFormat('MMMM d, yyyy').format(_selectedDate)}',
              style: TextStyle(color: widget.primaryColor),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: eventController,
                  decoration: InputDecoration(
                    labelText: 'Event Description',
                    border: const OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: widget.primaryColor),
                    ),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                Text(
                  'Select Color:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    _ColorOption(
                      color: Colors.blue,
                      isSelected: selectedColor == Colors.blue,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.blue;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.red,
                      isSelected: selectedColor == Colors.red,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.red;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.green,
                      isSelected: selectedColor == Colors.green,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.green;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.orange,
                      isSelected: selectedColor == Colors.orange,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.orange;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.purple,
                      isSelected: selectedColor == Colors.purple,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.purple;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.pink,
                      isSelected: selectedColor == Colors.pink,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.pink;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (eventController.text.trim().isNotEmpty) {
                    _addEvent(
                      _selectedDate,
                      eventController.text.trim(),
                      selectedColor,
                    );
                    Navigator.of(context).pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryColor,
                ),
                child: const Text('Add Event'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showEditEventDialog(
    BuildContext context,
    CalendarEvent event,
    DateTime date,
    int index,
  ) {
    final TextEditingController eventController = TextEditingController(
      text: event.title,
    );
    Color selectedColor = event.color;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(
              'Edit Event for ${DateFormat('MMMM d, yyyy').format(date)}',
              style: TextStyle(color: widget.primaryColor),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: eventController,
                  decoration: InputDecoration(
                    labelText: 'Event Description',
                    border: const OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: widget.primaryColor),
                    ),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                Text(
                  'Select Color:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    _ColorOption(
                      color: Colors.blue,
                      isSelected: selectedColor == Colors.blue,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.blue;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.red,
                      isSelected: selectedColor == Colors.red,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.red;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.green,
                      isSelected: selectedColor == Colors.green,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.green;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.orange,
                      isSelected: selectedColor == Colors.orange,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.orange;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.purple,
                      isSelected: selectedColor == Colors.purple,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.purple;
                        });
                      },
                    ),
                    _ColorOption(
                      color: Colors.pink,
                      isSelected: selectedColor == Colors.pink,
                      onTap: () {
                        setDialogState(() {
                          selectedColor = Colors.pink;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (eventController.text.trim().isNotEmpty) {
                    _editEvent(
                      date,
                      index,
                      eventController.text.trim(),
                      selectedColor,
                    );
                    Navigator.of(context).pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryColor,
                ),
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _addEvent(DateTime date, String title, Color color) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    setState(() {
      if (_customEvents.containsKey(normalizedDate)) {
        _customEvents[normalizedDate]!.add(
          CalendarEvent(title: title, color: color, isCustom: true),
        );
      } else {
        _customEvents[normalizedDate] = [
          CalendarEvent(title: title, color: color, isCustom: true),
        ];
      }
      _cachedAllEvents = _computeAllEvents();
    });
  }

  void _editEvent(DateTime date, int index, String newTitle, Color newColor) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    setState(() {
      if (_customEvents.containsKey(normalizedDate)) {
        _customEvents[normalizedDate]![index] = CalendarEvent(
          title: newTitle,
          color: newColor,
          isCustom: true,
        );
        _cachedAllEvents = _computeAllEvents();
      }
    });
  }

  void _deleteEvent(DateTime date, int index) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    setState(() {
      if (_customEvents.containsKey(normalizedDate)) {
        _customEvents[normalizedDate]!.removeAt(index);
        if (_customEvents[normalizedDate]!.isEmpty) {
          _customEvents.remove(normalizedDate);
        }
        _cachedAllEvents = _computeAllEvents();
      }
    });
  }

  List<CalendarEvent> _getEventsForDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    // Prioritize custom events
    if (_customEvents.containsKey(normalizedDate)) {
      return List.from(_customEvents[normalizedDate]!);
    }
    // Provided events
    if (widget.events != null && widget.events!.containsKey(normalizedDate)) {
      return List.from(widget.events![normalizedDate]!);
    }
    // Festival events
    return festivalEvents[normalizedDate] ?? [];
  }

  Map<DateTime, List<CalendarEvent>> _computeAllEvents() {
    final allEvents = <DateTime, List<CalendarEvent>>{};
    // Add custom events
    _customEvents.forEach((key, value) {
      allEvents[key] = List.from(value);
    });
    // Add provided events
    if (widget.events != null) {
      widget.events!.forEach((key, value) {
        if (allEvents.containsKey(key)) {
          allEvents[key]!.addAll(value);
        } else {
          allEvents[key] = List.from(value);
        }
      });
    }
    // Add festival events
    festivalEvents.forEach((key, value) {
      if (allEvents.containsKey(key)) {
        allEvents[key]!.addAll(value);
      } else {
        allEvents[key] = List.from(value);
      }
    });
    return allEvents;
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final double paddingValue = isSmallScreen ? 16.0 : 20.0;
    final double spacingValue = isSmallScreen ? 12.0 : 16.0;

    // Selected Date Events
    final selectedDateEvents = _getEventsForDate(_selectedDate);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: CalendarTheme.shadowColor.withOpacity(
              CalendarTheme.shadowOpacity,
            ),
            blurRadius: CalendarTheme.shadowBlurRadius,
            offset: CalendarTheme.shadowOffset,
          ),
        ],
      ),
      padding: EdgeInsets.all(paddingValue),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // MONTH-YEAR HEADER
            _MonthYearHeader(
              selectedDate: _selectedDate,
              primaryColor: widget.primaryColor,
              onMonthTap: () {
                setState(() {
                  _showMonthPicker = true;
                  _showYearPicker = false;
                });
              },
              onYearTap: () {
                setState(() {
                  _showYearPicker = true;
                  _showMonthPicker = false;
                  _yearPage = _calculateYearPage(_selectedDate.year);
                });
              },
              onPreviousMonth: () => _changeMonth(-1),
              onNextMonth: () => _changeMonth(1),
            ),
            SizedBox(height: spacingValue),
            // YEAR PICKER
            if (_showYearPicker) ...[
              Semantics(
                label: 'Year picker',
                child: _YearPickerGrid(
                  selectedDate: _selectedDate,
                  yearPage: _yearPage,
                  primaryColor: widget.primaryColor,
                  onYearSelected: (year) {
                    setState(() {
                      _selectedDate = _adjustDateForNewMonthYear(
                        _selectedDate,
                        _selectedDate.month,
                        year,
                      );
                      _showYearPicker = false;
                    });
                  },
                  onYearPageChanged: (newPage) {
                    setState(() => _yearPage = newPage);
                  },
                ),
              ),
              SizedBox(height: spacingValue),
            ],
            // MONTH PICKER
            if (_showMonthPicker) ...[
              Semantics(
                label: 'Month picker',
                child: _MonthPickerGrid(
                  selectedDate: _selectedDate,
                  primaryColor: widget.primaryColor,
                  onMonthSelected: (month) {
                    setState(() {
                      _selectedDate = _adjustDateForNewMonthYear(
                        _selectedDate,
                        month,
                        _selectedDate.year,
                      );
                      _showMonthPicker = false;
                    });
                  },
                ),
              ),
              SizedBox(height: spacingValue),
            ],
            // CALENDAR GRID + EVENT ACTIONS with swipe gestures
            if (!_showYearPicker && !_showMonthPicker) ...[
              GestureDetector(
                onHorizontalDragEnd: (details) {
                  if (details.velocity.pixelsPerSecond.dx > 0) {
                    _changeMonth(-1);
                  } else if (details.velocity.pixelsPerSecond.dx < 0) {
                    _changeMonth(1);
                  }
                },
                child: Column(
                  children: [
                    const _WeekdayHeader(),
                    const _CalendarDivider(),
                    _DayGrid(
                      selectedDate: _selectedDate,
                      primaryColor: widget.primaryColor,
                      events: _cachedAllEvents,
                      onDateSelected: (date) {
                        setState(() => _selectedDate = date);
                        widget.onDateSelected(date);
                      },
                      onDayLongPress:
                          widget.onDayLongPress ??
                          (date) => _showFestivalDialog(context, date),
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacingValue),
              // EVENTS LIST
              if (selectedDateEvents.isNotEmpty)
                _EventsSection(
                  selectedDate: _selectedDate,
                  events: selectedDateEvents,
                  primaryColor: widget.primaryColor,
                  onEdit: (event, index) => _showEditEventDialog(
                    context,
                    event,
                    _selectedDate,
                    index,
                  ),
                  onDelete: (index) => _deleteEvent(_selectedDate, index),
                ),
              SizedBox(height: spacingValue),
              // ADD EVENT BUTTON
              _AddEventButton(
                primaryColor: widget.primaryColor,
                onPressed: () => _showAddEventDialog(context),
              ),
              SizedBox(height: spacingValue),
              // TODAY BUTTON AT BOTTOM
              Semantics(
                label: 'Go to today',
                child: _TodayButton(
                  primaryColor: widget.primaryColor,
                  onPressed: () {
                    final today = DateTime.now();
                    setState(() => _selectedDate = today);
                    widget.onDateSelected(today);
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  int _calculateYearPage(int year) {
    const yearsPerPage = 16;
    const startYear = 2000;
    final yearDifference = year - startYear;
    return (yearDifference / yearsPerPage).floor();
  }

  DateTime _adjustDateForNewMonthYear(
    DateTime currentDate,
    int newMonth,
    int newYear,
  ) {
    final daysInNewMonth = DateTime(newYear, newMonth + 1, 0).day;
    final newDay = currentDate.day <= daysInNewMonth
        ? currentDate.day
        : daysInNewMonth;
    return DateTime(newYear, newMonth, newDay);
  }

  void _changeMonth(int delta) {
    setState(() {
      _selectedDate = _adjustDateForNewMonthYear(
        _selectedDate,
        _selectedDate.month + delta,
        _selectedDate.year,
      );
    });
  }
}

// Weekday Header Widget
class _WeekdayHeader extends StatelessWidget {
  const _WeekdayHeader();

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final double weekdayFontSize = isSmallScreen ? 11.0 : 13.0;
    final weekdays = DateFormat().dateSymbols.SHORTWEEKDAYS;
    final adjustedWeekdays = weekdays;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: adjustedWeekdays
            .map(
              (day) => Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: isSmallScreen ? 10.0 : 14.0,
                  ),
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                      fontSize: weekdayFontSize,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

// Calendar Divider Widget
class _CalendarDivider extends StatelessWidget {
  const _CalendarDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            CalendarTheme.dividerColor.withOpacity(
              CalendarTheme.dividerOpacity,
            ),
            CalendarTheme.dividerColor,
            CalendarTheme.dividerColor.withOpacity(
              CalendarTheme.dividerOpacity,
            ),
          ],
        ),
      ),
    );
  }
}

// Day Grid Widget
class _DayGrid extends StatelessWidget {
  final DateTime selectedDate;
  final Color primaryColor;
  final Map<DateTime, List<CalendarEvent>>? events;
  final Function(DateTime) onDateSelected;
  final Function(DateTime)? onDayLongPress;

  const _DayGrid({
    required this.selectedDate,
    required this.primaryColor,
    required this.events,
    required this.onDateSelected,
    this.onDayLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final double spacing = isSmallScreen ? 6.0 : 10.0;
    final double fontSize = isSmallScreen ? 13.0 : 15.0;
    final int daysInMonth = DateTime(
      selectedDate.year,
      selectedDate.month + 1,
      0,
    ).day;
    final int firstWeekday = DateTime(
      selectedDate.year,
      selectedDate.month,
      1,
    ).weekday;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: daysInMonth + (firstWeekday == 7 ? 0 : firstWeekday),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: 1.2,
      ),
      itemBuilder: (context, index) {
        if (index < (firstWeekday == 7 ? 0 : firstWeekday)) {
          return const SizedBox.shrink();
        }
        final day = index - (firstWeekday == 7 ? 0 : firstWeekday - 1);
        final date = DateTime(selectedDate.year, selectedDate.month, day);
        return _DayTile(
          key: ValueKey(date),
          date: date,
          selectedDate: selectedDate,
          primaryColor: primaryColor,
          events: events?[DateTime(date.year, date.month, date.day)],
          onDateSelected: onDateSelected,
          onDayLongPress: onDayLongPress,
          fontSize: fontSize,
        );
      },
    );
  }
}

// ADD EVENT BUTTON WIDGET
class _AddEventButton extends StatelessWidget {
  final Color primaryColor;
  final VoidCallback onPressed;

  const _AddEventButton({required this.primaryColor, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.add, size: 20),
        label: const Text('Add Event'),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 2,
        ),
      ),
    );
  }
}

// COLOR OPTION WIDGET FOR EVENT COLOR SELECTION
class _ColorOption extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _ColorOption({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected
              ? Border.all(color: Colors.white, width: 3)
              : Border.all(color: Colors.grey[300]!, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }
}

// EVENTS SECTION WIDGET - SHOWS EVENTS BELOW CALENDAR
class _EventsSection extends StatelessWidget {
  final DateTime selectedDate;
  final List<CalendarEvent> events;
  final Color primaryColor;
  final Function(CalendarEvent, int) onEdit;
  final Function(int) onDelete;

  const _EventsSection({
    required this.selectedDate,
    required this.events,
    required this.primaryColor,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            children: [
              Icon(Icons.event_note, color: primaryColor, size: 20),
              const SizedBox(width: 8),
              Text(
                DateFormat('MMMM d, yyyy').format(selectedDate),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${events.length} event${events.length > 1 ? 's' : ''}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        Column(
          children: events.asMap().entries.map((entry) {
            final index = entry.key;
            final event = entry.value;
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 40,
                    decoration: BoxDecoration(
                      color: event.color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'All day',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (event.isCustom) ...[
                    IconButton(
                      icon: const Icon(Icons.edit, size: 20),
                      onPressed: () => onEdit(event, index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, size: 20),
                      onPressed: () => onDelete(index),
                    ),
                  ] else
                    Icon(
                      Icons.chevron_right,
                      color: Colors.grey[400],
                      size: 24,
                    ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// Month and Year Header Widget
class _MonthYearHeader extends StatelessWidget {
  final DateTime selectedDate;
  final Color primaryColor;
  final VoidCallback onMonthTap;
  final VoidCallback onYearTap;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  const _MonthYearHeader({
    required this.selectedDate,
    required this.primaryColor,
    required this.onMonthTap,
    required this.onYearTap,
    required this.onPreviousMonth,
    required this.onNextMonth,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final double iconSize = isSmallScreen ? 24.0 : 28.0;
    final double fontSize = isSmallScreen ? 16.0 : 18.0;
    final double padding = isSmallScreen ? 8.0 : 12.0;
    return Container(
      padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 8.0 : 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: onPreviousMonth,
            icon: Icon(Icons.chevron_left, color: primaryColor, size: iconSize),
            splashRadius: 20,
            padding: const EdgeInsets.all(4),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: onMonthTap,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: padding,
                      vertical: isSmallScreen ? 6.0 : 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      DateFormat('MMMM').format(selectedDate),
                      style: TextStyle(
                        fontSize: fontSize,
                        fontWeight: FontWeight.w600,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: isSmallScreen ? 6.0 : 8.0),
                GestureDetector(
                  onTap: onYearTap,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: padding,
                      vertical: isSmallScreen ? 6.0 : 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      selectedDate.year.toString(),
                      style: TextStyle(
                        fontSize: fontSize,
                        fontWeight: FontWeight.w600,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onNextMonth,
            icon: Icon(
              Icons.chevron_right,
              color: primaryColor,
              size: iconSize,
            ),
            splashRadius: 20,
            padding: const EdgeInsets.all(4),
          ),
        ],
      ),
    );
  }
}

// Year Picker Grid Widget
class _YearPickerGrid extends StatelessWidget {
  final DateTime selectedDate;
  final int yearPage;
  final Color primaryColor;
  final Function(int) onYearSelected;
  final Function(int) onYearPageChanged;

  const _YearPickerGrid({
    required this.selectedDate,
    required this.yearPage,
    required this.primaryColor,
    required this.onYearSelected,
    required this.onYearPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final double containerHeight = isSmallScreen ? 220.0 : 240.0;
    final double itemMargin = isSmallScreen ? 6.0 : 8.0;
    final double fontSize = isSmallScreen ? 12.0 : 14.0;
    final currentYear = DateTime.now().year;
    const yearsPerPage = 16;
    final startYear = 2000 + (yearPage * yearsPerPage);
    final endYear = startYear + yearsPerPage - 1;
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: yearPage > 0
                      ? () => onYearPageChanged(yearPage - 1)
                      : null,
                  icon: Icon(
                    Icons.chevron_left,
                    color: yearPage > 0 ? primaryColor : Colors.grey,
                    size: 24,
                  ),
                  splashRadius: 20,
                  padding: const EdgeInsets.all(6),
                ),
                Text(
                  '$startYear - $endYear',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 16.0 : 18.0,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                ),
                IconButton(
                  onPressed: () => onYearPageChanged(yearPage + 1),
                  icon: Icon(
                    Icons.chevron_right,
                    color: primaryColor,
                    size: 24,
                  ),
                  splashRadius: 20,
                  padding: const EdgeInsets.all(6),
                ),
              ],
            ),
          ),
          Container(
            height: containerHeight,
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 12.0 : 16.0,
              vertical: 12.0,
            ),
            child: Column(
              children: List.generate(4, (row) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: List.generate(4, (col) {
                        final index = (row * 4) + col;
                        final year = startYear + index;
                        return _YearItem(
                          year: year,
                          isSelected: year == selectedDate.year,
                          isCurrentYear: year == currentYear,
                          primaryColor: primaryColor,
                          onTap: () => onYearSelected(year),
                          margin: itemMargin,
                          fontSize: fontSize,
                        );
                      }),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

// Year Item Widget
class _YearItem extends StatelessWidget {
  final int year;
  final bool isSelected;
  final bool isCurrentYear;
  final Color primaryColor;
  final VoidCallback onTap;
  final double margin;
  final double fontSize;

  const _YearItem({
    required this.year,
    required this.isSelected,
    required this.isCurrentYear,
    required this.primaryColor,
    required this.onTap,
    required this.margin,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: margin),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected
                    ? primaryColor
                    : (isCurrentYear
                          ? primaryColor.withOpacity(0.1)
                          : Colors.white),
                borderRadius: BorderRadius.circular(16),
                border: isCurrentYear && !isSelected
                    ? Border.all(
                        color: primaryColor.withOpacity(0.3),
                        width: 2.0,
                      )
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  year.toString(),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[800],
                    fontWeight: isSelected || isCurrentYear
                        ? FontWeight.w600
                        : FontWeight.normal,
                    fontSize: fontSize,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Month Picker Grid Widget
class _MonthPickerGrid extends StatelessWidget {
  final DateTime selectedDate;
  final Color primaryColor;
  final Function(int) onMonthSelected;

  const _MonthPickerGrid({
    required this.selectedDate,
    required this.primaryColor,
    required this.onMonthSelected,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    final double spacing = isSmallScreen ? 8.0 : 12.0;
    final currentMonth = DateTime.now().month;
    final months = DateFormat().dateSymbols.STANDALONEMONTHS;
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Select Month',
              style: TextStyle(
                fontSize: isSmallScreen ? 16.0 : 18.0,
                fontWeight: FontWeight.w600,
                color: primaryColor,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: spacing,
                crossAxisSpacing: spacing,
                childAspectRatio: 1.8,
              ),
              itemCount: months.length,
              itemBuilder: (context, index) {
                final monthIndex = index + 1;
                final isSelected = monthIndex == selectedDate.month;
                final isCurrentMonth = monthIndex == currentMonth;
                return _MonthItem(
                  monthName: months[index],
                  monthIndex: monthIndex,
                  isSelected: isSelected,
                  isCurrentMonth: isCurrentMonth,
                  primaryColor: primaryColor,
                  onTap: () => onMonthSelected(monthIndex),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Month Item Widget
class _MonthItem extends StatelessWidget {
  final String monthName;
  final int monthIndex;
  final bool isSelected;
  final bool isCurrentMonth;
  final Color primaryColor;
  final VoidCallback onTap;

  const _MonthItem({
    required this.monthName,
    required this.monthIndex,
    required this.isSelected,
    required this.isCurrentMonth,
    required this.primaryColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor
                : (isCurrentMonth
                      ? primaryColor.withOpacity(0.1)
                      : Colors.white),
            borderRadius: BorderRadius.circular(16),
            border: isCurrentMonth && !isSelected
                ? Border.all(color: primaryColor.withOpacity(0.3), width: 2.0)
                : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: Text(
              monthName.substring(0, 3),
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[800],
                fontWeight: isSelected || isCurrentMonth
                    ? FontWeight.w600
                    : FontWeight.normal,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Day Tile Widget
class _DayTile extends StatelessWidget {
  final DateTime date;
  final DateTime selectedDate;
  final Color primaryColor;
  final List<CalendarEvent>? events;
  final Function(DateTime) onDateSelected;
  final Function(DateTime)? onDayLongPress;
  final double fontSize;

  const _DayTile({
    super.key,
    required this.date,
    required this.selectedDate,
    required this.primaryColor,
    required this.events,
    required this.onDateSelected,
    this.onDayLongPress,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final isSelected =
        date.day == selectedDate.day &&
        date.month == selectedDate.month &&
        date.year == selectedDate.year;
    final isToday =
        date.day == today.day &&
        date.month == today.month &&
        date.year == today.year;
    final hasEvents = events != null && events!.isNotEmpty;
    final isWeekend = date.weekday == 6 || date.weekday == 7;
    return Semantics(
      label: _getSemanticLabel(date, isToday, isSelected, hasEvents),
      button: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onDateSelected(date),
          onLongPress: onDayLongPress != null
              ? () => onDayLongPress!(date)
              : null,
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              color: isSelected
                  ? primaryColor
                  : (isToday
                        ? primaryColor.withOpacity(0.1)
                        : (isWeekend
                              ? CalendarTheme.weekendBackground.withOpacity(
                                  CalendarTheme.weekendOpacity,
                                )
                              : Colors.transparent)),
              borderRadius: BorderRadius.circular(16),
              border: isToday && !isSelected
                  ? Border.all(color: primaryColor.withOpacity(0.4), width: 2.0)
                  : null,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    "${date.day}",
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : (isToday
                                ? primaryColor
                                : (isWeekend
                                      ? CalendarTheme.weekendTextColor
                                      : Colors.grey[800])),
                      fontWeight: isSelected || isToday
                          ? FontWeight.w600
                          : FontWeight.normal,
                      fontSize: fontSize,
                    ),
                  ),
                ),
                if (isToday && !isSelected)
                  const Positioned(
                    top: 6,
                    right: 6,
                    child: SizedBox(
                      width: 5,
                      height: 5,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                if (hasEvents && !isSelected)
                  Positioned(
                    bottom: 4,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: events!
                          .take(3)
                          .map(
                            (event) => Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                color: event.color,
                                shape: BoxShape.circle,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getSemanticLabel(
    DateTime date,
    bool isToday,
    bool isSelected,
    bool hasEvents,
  ) {
    final dateFormat = DateFormat('EEEE, MMMM d, y');
    String label = dateFormat.format(date);
    if (isToday) {
      label += ', Today';
    }
    if (isSelected) {
      label += ', Selected';
    }
    if (hasEvents) {
      label += ', Has events';
    }
    return label;
  }
}

// Today Button Widget
class _TodayButton extends StatelessWidget {
  final Color primaryColor;
  final VoidCallback onPressed;

  const _TodayButton({required this.primaryColor, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: isSmallScreen ? 12.0 : 14.0,
            ),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Today',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.w600,
                fontSize: isSmallScreen ? 16.0 : 18.0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
