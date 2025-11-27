import 'package:flutter/material.dart';

class TimerTab extends StatelessWidget {
  final Duration timerRemaining;
  final bool isTimerRunning;
  final bool isDark;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onReset;
  final String Function(Duration) formatTimer;

  const TimerTab({
    Key? key,
    required this.timerRemaining,
    required this.isTimerRunning,
    required this.isDark,
    required this.onStart,
    required this.onPause,
    required this.onReset,
    required this.formatTimer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    final isTablet = screenWidth > 600;
    final isTimerCompleted = timerRemaining.inSeconds == 0;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // Header
          Padding(
            padding: EdgeInsets.fromLTRB(
              isSmallScreen ? 20 : 24,
              isSmallScreen ? 16 : 20,
              isSmallScreen ? 20 : 24,
              16,
            ),
            child: Row(
              children: [
                Text(
                  'Timer',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 24 : 28,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Spacer(),
                // Timer Status Indicator
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isTimerRunning
                        ? Colors.green.withOpacity(0.2)
                        : (isTimerCompleted
                              ? Colors.orange.withOpacity(0.2)
                              : (isDark ? Colors.grey[800] : Colors.grey[200])),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isTimerRunning
                          ? Colors.green
                          : (isTimerCompleted
                                ? Colors.orange
                                : (isDark
                                      ? Colors.grey[600]!
                                      : Colors.grey[400]!)),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isTimerRunning
                              ? Colors.green
                              : (isTimerCompleted
                                    ? Colors.orange
                                    : Colors.grey),
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        isTimerRunning
                            ? 'Running'
                            : (isTimerCompleted ? 'Completed' : 'Ready'),
                        style: TextStyle(
                          fontSize: isSmallScreen ? 10 : 12,
                          fontWeight: FontWeight.w600,
                          color: isTimerRunning
                              ? Colors.green
                              : (isTimerCompleted
                                    ? Colors.orange
                                    : (isDark
                                          ? Colors.grey[300]
                                          : Colors.grey[700])),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Timer Display and Controls
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Timer Circle
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background Circle
                    Container(
                      width: isTablet ? 300 : (isSmallScreen ? 200 : 240),
                      height: isTablet ? 300 : (isSmallScreen ? 200 : 240),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: isDark
                              ? [Colors.grey[800]!, Colors.grey[900]!]
                              : [Colors.white, Colors.grey[100]!],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(isDark ? 0.2 : 0.1),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                        border: Border.all(
                          color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                          width: 2,
                        ),
                      ),
                    ),

                    // Progress Ring (if running)
                    if (isTimerRunning && !isTimerCompleted)
                      Container(
                        width: isTablet ? 300 : (isSmallScreen ? 200 : 240),
                        height: isTablet ? 300 : (isSmallScreen ? 200 : 240),
                        child: CircularProgressIndicator(
                          value:
                              1 -
                              (timerRemaining.inSeconds /
                                  Duration(minutes: 5).inSeconds),
                          strokeWidth: 4,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFF0b47b0),
                          ),
                          backgroundColor: Colors.transparent,
                        ),
                      ),

                    // Timer Text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          formatTimer(timerRemaining),
                          style: TextStyle(
                            fontSize: isTablet ? 64 : (isSmallScreen ? 48 : 56),
                            fontWeight: FontWeight.w300,
                            fontFamily: 'Courier',
                            color: isTimerCompleted
                                ? Colors.orange
                                : (isDark ? Colors.white : Colors.black87),
                            letterSpacing: 2,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          isTimerCompleted ? 'Time\'s Up!' : 'Countdown',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 14 : 16,
                            fontWeight: FontWeight.w500,
                            color: isTimerCompleted
                                ? Colors.orange
                                : (isDark
                                      ? Colors.grey[400]
                                      : Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: isSmallScreen ? 40 : 50),

                // Control Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _buildControlButtons(isSmallScreen),
                ),

                SizedBox(height: isSmallScreen ? 20 : 30),

                // Quick Set Buttons
                _buildQuickSetButtons(isSmallScreen, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildControlButtons(bool isSmallScreen) {
    final buttons = <Widget>[];

    if (!isTimerRunning && timerRemaining.inSeconds > 0) {
      buttons.add(
        _buildControlButton('Start', Colors.green, onStart, isSmallScreen),
      );
    } else if (isTimerRunning) {
      buttons.add(
        _buildControlButton('Pause', Colors.orange, onPause, isSmallScreen),
      );
    }

    if (timerRemaining.inSeconds < Duration(minutes: 5).inSeconds) {
      if (buttons.isNotEmpty) {
        buttons.add(SizedBox(width: isSmallScreen ? 16 : 20));
      }
      buttons.add(
        _buildControlButton('Reset', Colors.red, onReset, isSmallScreen),
      );
    }

    return buttons;
  }

  Widget _buildControlButton(
    String text,
    Color color,
    VoidCallback onPressed,
    bool isSmallScreen,
  ) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(25),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: onPressed,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isSmallScreen ? 28 : 32,
            vertical: isSmallScreen ? 14 : 16,
          ),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallScreen ? 16 : 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickSetButtons(bool isSmallScreen, bool isDark) {
    final quickTimes = [
      {'label': '1 min', 'duration': Duration(minutes: 1)},
      {'label': '5 min', 'duration': Duration(minutes: 5)},
      {'label': '10 min', 'duration': Duration(minutes: 10)},
      {'label': '15 min', 'duration': Duration(minutes: 15)},
    ];

    return Column(
      children: [
        Text(
          'Quick Set',
          style: TextStyle(
            fontSize: isSmallScreen ? 14 : 16,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
        SizedBox(height: 12),
        Wrap(
          spacing: isSmallScreen ? 8 : 12,
          runSpacing: isSmallScreen ? 8 : 12,
          alignment: WrapAlignment.center,
          children: quickTimes.map((time) {
            return Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  // This would need to be connected to a setTimer function
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 16 : 20,
                    vertical: isSmallScreen ? 8 : 10,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[800] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    time['label'] as String,
                    style: TextStyle(
                      fontSize: isSmallScreen ? 12 : 14,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.grey[300] : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
