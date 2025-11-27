import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'world_clock_tab.dart';
import 'alarm_tab.dart';
import 'stopwatch_tab.dart';
import 'timer_tab.dart';

class ClockScreen extends StatefulWidget {
  @override
  _ClockScreenState createState() => _ClockScreenState();
}

class _ClockScreenState extends State<ClockScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late Timer _timer;
  DateTime _now = DateTime.now();

  // Stopwatch variables
  Stopwatch _stopwatch = Stopwatch();
  List<String> _laps = [];

  // Timer variables
  Duration _timerDuration = Duration(minutes: 5);
  Duration _timerRemaining = Duration(minutes: 5);
  bool _isTimerRunning = false;
  Timer? _timerTimer;

  // Alarm list
  List<Map<String, dynamic>> alarms = [
    {
      "time": "07:00",
      "ampm": "AM",
      "label": "Wake Up",
      "enabled": true,
      "days": ["Mon", "Tue", "Wed", "Thu", "Fri"],
    },
    {
      "time": "12:00",
      "ampm": "PM",
      "label": "Lunch",
      "enabled": true,
      "days": ["Mon", "Tue", "Wed", "Thu", "Fri"],
    },
    {
      "time": "18:00",
      "ampm": "PM",
      "label": "Workout",
      "enabled": false,
      "days": ["Mon", "Wed", "Fri"],
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _stopwatch.stop();
    _timerTimer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  String _formatTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final ampm = time.hour < 12 ? 'AM' : 'PM';
    return '$hour:$minute $ampm';
  }

  void _startStopwatch() {
    setState(() {
      if (_stopwatch.isRunning) {
        _stopwatch.stop();
      } else {
        _stopwatch.start();
      }
    });
  }

  void _resetStopwatch() {
    setState(() {
      _stopwatch.reset();
      _laps.clear();
    });
  }

  void _recordLap() {
    setState(() {
      _laps.insert(0, _formatStopwatch(_stopwatch.elapsed));
    });
  }

  // In your parent widget where you use StopwatchTab
  String _formatStopwatch(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    final centiseconds = twoDigits(
      (duration.inMilliseconds.remainder(1000) ~/ 10),
    );

    return '$minutes:$seconds.$centiseconds';
  }

  // In your parent widget (where you manage the stopwatch state)
  void _deleteLap(int index) {
    setState(() {
      _laps.removeAt(index);
    });
    HapticFeedback.mediumImpact(); // Optional: Add haptic feedback
  }

  // Or if you want to delete the last lap:
  void _deleteLastLap() {
    if (_laps.isNotEmpty) {
      setState(() {
        _laps.removeLast();
      });
      HapticFeedback.mediumImpact();
    }
  }

  void _startTimer() {
    setState(() {
      _isTimerRunning = true;
      _timerTimer = Timer.periodic(Duration(seconds: 1), (timer) {
        setState(() {
          if (_timerRemaining.inSeconds > 0) {
            _timerRemaining = _timerRemaining - Duration(seconds: 1);
          } else {
            _isTimerRunning = false;
            timer.cancel();
          }
        });
      });
    });
  }

  void _pauseTimer() {
    setState(() {
      _isTimerRunning = false;
      _timerTimer?.cancel();
    });
  }

  void _resetTimer() {
    setState(() {
      _isTimerRunning = false;
      _timerTimer?.cancel();
      _timerRemaining = _timerDuration;
    });
  }

  String _formatTimer(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  void _showAddAlarmDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Alarm', style: TextStyle(fontWeight: FontWeight.w600)),
        content: Container(
          height: 200,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Time Picker',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Label',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel', style: TextStyle(color: Colors.grey[600])),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? Colors.grey[900] : Colors.grey[50];
    final cardColor = isDark ? Colors.grey[800]! : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          'Clock',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 34),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true, // <-- Make tabs scrollable
          indicatorColor: Colors.orange,
          labelColor: Colors.orange,
          unselectedLabelColor: isDark ? Colors.grey[400] : Colors.grey[600],
          labelStyle: TextStyle(fontWeight: FontWeight.w600),
          unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal),
          tabs: [
            Tab(text: "World Clock"),
            Tab(text: "Alarm"),
            Tab(text: "Stopwatch"),
            Tab(text: "Timer"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          WorldClockTab(
            now: _now,
            formatTime: _formatTime,
            isDark: isDark,
            cardColor: cardColor,
          ),
          AlarmTab(
            alarms: alarms,
            isDark: isDark,
            cardColor: cardColor,
            onAlarmToggle: (index, value) {
              setState(() {
                alarms[index]["enabled"] = value;
              });
            },
            onAlarmDelete: (index) {
              setState(() {
                alarms.removeAt(index);
              });
            },
            onAddAlarm: _showAddAlarmDialog,
          ),
          // In your parent widget
          StopwatchTab(
            stopwatch: _stopwatch,
            laps: _laps,
            isDark: isDark,
            onStartStop: _startStopwatch,
            onReset: _resetStopwatch,
            onLap: _recordLap,
            onDeleteLap: (index) {
              setState(() {
                _laps.removeAt(index);
              });
            },
            formatStopwatch: (duration) {
              String twoDigits(int n) => n.toString().padLeft(2, '0');
              final minutes = twoDigits(duration.inMinutes.remainder(60));
              final seconds = twoDigits(duration.inSeconds.remainder(60));
              final centiseconds = twoDigits(
                (duration.inMilliseconds.remainder(1000) ~/ 10),
              );
              return '$minutes:$seconds.$centiseconds';
            },
          ),
          TimerTab(
            timerRemaining: _timerRemaining,
            isTimerRunning: _isTimerRunning,
            isDark: isDark,
            onStart: _startTimer,
            onPause: _pauseTimer,
            onReset: _resetTimer,
            formatTimer: _formatTimer,
          ),
        ],
      ),
    );
  }
}
