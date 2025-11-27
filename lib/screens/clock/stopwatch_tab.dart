import 'dart:async';

import 'package:calendar_app/screens/clock/laps_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Constants for maintainability
class StopwatchUIConstants {
  static const double circleSize = 280.0;
  static const double progressSize = 260.0;
  static const double timeFontSize = 42.0;
  static const Duration buttonAnimationDuration = Duration(milliseconds: 400);
  static const Duration containerAnimationDuration = Duration(
    milliseconds: 500,
  );
  static const Duration progressUpdateInterval = Duration(milliseconds: 16);
}

class StopwatchTab extends StatefulWidget {
  final Stopwatch stopwatch;
  final List<String> laps;
  final bool isDark;
  final VoidCallback onStartStop;
  final VoidCallback onReset;
  final VoidCallback onLap;
  final Function(int) onDeleteLap;
  final String Function(Duration) formatStopwatch;

  const StopwatchTab({
    Key? key,
    required this.stopwatch,
    required this.laps,
    required this.isDark,
    required this.onStartStop,
    required this.onReset,
    required this.onLap,
    required this.onDeleteLap,
    required this.formatStopwatch,
  }) : super(key: key);

  @override
  State<StopwatchTab> createState() => _StopwatchTabState();
}

class _StopwatchTabState extends State<StopwatchTab>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<Duration> _elapsedNotifier = ValueNotifier(Duration.zero);
  late AnimationController _progressController;
  Timer? _updateTimer;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    );
    _startUpdateTimer();
  }

  @override
  void didUpdateWidget(StopwatchTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.stopwatch.isRunning != oldWidget.stopwatch.isRunning) {
      if (widget.stopwatch.isRunning) {
        _startUpdateTimer();
        _progressController.repeat();
      } else {
        _stopUpdateTimer();
        _progressController.stop();
      }
    }
  }

  void _startUpdateTimer() {
    _updateTimer?.cancel();
    _updateTimer = Timer.periodic(StopwatchUIConstants.progressUpdateInterval, (
      _,
    ) {
      if (widget.stopwatch.isRunning) {
        _elapsedNotifier.value = widget.stopwatch.elapsed;
        final progress =
            (widget.stopwatch.elapsed.inMilliseconds % 60000) / 60000;
        _progressController.value = progress;
      }
    });
  }

  void _stopUpdateTimer() {
    _updateTimer?.cancel();
    _updateTimer = null;
  }

  @override
  void dispose() {
    _stopUpdateTimer();
    _progressController.dispose();
    _elapsedNotifier.dispose();
    super.dispose();
  }

  void _handleButtonPress(VoidCallback onPressed) {
    HapticFeedback.mediumImpact();
    onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Timer section
        Expanded(
          flex: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTimerDisplay(),
              const SizedBox(height: 40),
              _buildControlButtons(),
            ],
          ),
        ),

        // Laps section - ONLY show if there are laps
        if (widget.laps.isNotEmpty) ...[
          Container(
            height: 1,
            color: widget.isDark ? Colors.grey[800] : Colors.grey[200],
          ),
          Expanded(
            flex: 2,
            child: LapsListView(
              key: ValueKey('laps_${widget.laps.length}'),
              laps: widget.laps,
              isDark: widget.isDark,
              onDeleteLap: widget.onDeleteLap,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTimerDisplay() {
    final bool isRunning = widget.stopwatch.isRunning;
    final Color activeColor = widget.isDark
        ? Colors.green[300]!
        : Colors.green[600]!;
    final Color inactiveColor = widget.isDark
        ? Colors.grey[700]!
        : Colors.grey[300]!;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer Circle
        Container(
          width: StopwatchUIConstants.circleSize,
          height: StopwatchUIConstants.circleSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isRunning ? activeColor : inactiveColor,
              width: 4,
            ),
            boxShadow: [
              if (isRunning)
                BoxShadow(
                  color: activeColor.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
            ],
          ),
        ),

        // Progress Circle
        if (isRunning)
          SizedBox(
            width: StopwatchUIConstants.progressSize,
            height: StopwatchUIConstants.progressSize,
            child: CircularProgressIndicator(
              value: _progressController.value,
              strokeWidth: 3,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(activeColor),
            ),
          ),

        // Time Display
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ValueListenableBuilder<Duration>(
              valueListenable: _elapsedNotifier,
              builder: (_, elapsed, __) => Text(
                widget.formatStopwatch(elapsed),
                style: TextStyle(
                  fontSize: StopwatchUIConstants.timeFontSize,
                  fontWeight: FontWeight.w300,
                  fontFamily: 'Courier',
                  color: isRunning
                      ? activeColor
                      : (widget.isDark ? Colors.white : Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 8),
            AnimatedOpacity(
              duration: StopwatchUIConstants.containerAnimationDuration,
              opacity: isRunning ? 1.0 : 0.0,
              child: Text(
                'RUNNING',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isRunning ? activeColor : Colors.transparent,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildControlButtons() {
    final bool isRunning = widget.stopwatch.isRunning;
    final bool hasElapsedTime = widget.stopwatch.elapsed.inSeconds > 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!isRunning) ...[
          StopwatchButton(
            text: 'Start',
            color: Colors.green,
            onPressed: () => _handleButtonPress(widget.onStartStop),
            semanticLabel: 'Start stopwatch',
          ),
          if (hasElapsedTime) ...[
            const SizedBox(width: 20),
            StopwatchButton(
              text: 'Reset',
              color: Colors.grey,
              onPressed: () => _handleButtonPress(widget.onReset),
              semanticLabel: 'Reset stopwatch',
            ),
          ],
        ] else ...[
          StopwatchButton(
            text: 'Lap',
            color: Colors.blue,
            onPressed: () => _handleButtonPress(widget.onLap),
            semanticLabel: 'Record lap time',
          ),
          const SizedBox(width: 20),
          StopwatchButton(
            text: 'Stop',
            color: Colors.red,
            onPressed: () => _handleButtonPress(widget.onStartStop),
            semanticLabel: 'Stop stopwatch',
          ),
        ],
      ],
    );
  }
}

class StopwatchButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;
  final String semanticLabel;

  const StopwatchButton({
    Key? key,
    required this.text,
    required this.color,
    required this.onPressed,
    required this.semanticLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(50),
        elevation: 2,
        child: InkWell(
          borderRadius: BorderRadius.circular(50),
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
