import 'package:flutter/material.dart';

class AlarmTab extends StatelessWidget {
  final List<Map<String, dynamic>> alarms;
  final bool isDark;
  final Color cardColor;
  final Function(int, bool) onAlarmToggle;
  final Function(int) onAlarmDelete;
  final VoidCallback onAddAlarm;

  const AlarmTab({
    Key? key,
    required this.alarms,
    required this.isDark,
    required this.cardColor,
    required this.onAlarmToggle,
    required this.onAlarmDelete,
    required this.onAddAlarm,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    final isTablet = screenWidth > 600;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: isSmallScreen ? 60 : 70),
        child: FloatingActionButton(
          onPressed: onAddAlarm,
          backgroundColor: Color(0xFF0b47b0),
          foregroundColor: Colors.white,
          elevation: 6,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF0b47b0), Color(0xFF011096)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF0b47b0).withOpacity(0.4),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.add,
              size: isSmallScreen ? 24 : 28,
              color: Colors.white,
            ),
          ),
        ),
      ),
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
                  'Alarms',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 24 : 28,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[800] : Colors.grey[200],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${alarms.length}',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 12 : 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.grey[300] : Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Alarms List
          Expanded(
            child: alarms.isEmpty
                ? _buildEmptyState(isDark, isSmallScreen)
                : ListView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 16 : 20,
                      vertical: 8,
                    ),
                    itemCount: alarms.length,
                    itemBuilder: (context, index) {
                      final alarm = alarms[index];
                      return _buildAlarmCard(
                        alarm: alarm,
                        index: index,
                        isDark: isDark,
                        isSmallScreen: isSmallScreen,
                        isTablet: isTablet,
                        screenWidth: screenWidth,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark, bool isSmallScreen) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: isSmallScreen ? 80 : 100,
            height: isSmallScreen ? 80 : 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0b47b0), Color(0xFF011096)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.alarm,
              size: isSmallScreen ? 40 : 50,
              color: Colors.white,
            ),
          ),
          SizedBox(height: isSmallScreen ? 16 : 20),
          Text(
            'No Alarms',
            style: TextStyle(
              fontSize: isSmallScreen ? 18 : 20,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.grey[800],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Tap + to add your first alarm',
            style: TextStyle(
              fontSize: isSmallScreen ? 14 : 16,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlarmCard({
    required Map<String, dynamic> alarm,
    required int index,
    required bool isDark,
    required bool isSmallScreen,
    required bool isTablet,
    required double screenWidth,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: isSmallScreen ? 12 : 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.1 : 0.05),
            blurRadius: 15,
            offset: Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isDark ? Colors.grey[700]! : Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Handle alarm tap for editing
          },
          child: Padding(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
            child: Row(
              children: [
                // Time Section - Takes most of the space
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Flexible(
                            child: Text(
                              alarm["time"],
                              style: TextStyle(
                                fontSize: isTablet
                                    ? 42
                                    : (isSmallScreen ? 32 : 36),
                                fontWeight: FontWeight.w300,
                                color: alarm["enabled"]
                                    ? (isDark ? Colors.white : Colors.black87)
                                    : (isDark
                                          ? Colors.grey[500]
                                          : Colors.grey[400]),
                                height: 0.9,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            alarm["ampm"],
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14 : 16,
                              fontWeight: FontWeight.w500,
                              color: alarm["enabled"]
                                  ? (isDark
                                        ? Colors.grey[400]
                                        : Colors.grey[600])
                                  : (isDark
                                        ? Colors.grey[600]
                                        : Colors.grey[400]),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: isSmallScreen ? 4 : 6),
                      Text(
                        alarm["label"],
                        style: TextStyle(
                          fontSize: isSmallScreen ? 14 : 16,
                          fontWeight: FontWeight.w500,
                          color: alarm["enabled"]
                              ? (isDark ? Colors.grey[400] : Colors.grey[600])
                              : (isDark ? Colors.grey[600] : Colors.grey[400]),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: isSmallScreen ? 2 : 4),
                      Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: (alarm["days"] as List).map<Widget>((day) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: alarm["enabled"]
                                  ? _getDayChipColor(isDark)
                                  : (isDark
                                        ? Colors.grey[700]!
                                        : Colors.grey[200]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              day,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: alarm["enabled"]
                                    ? Colors.white
                                    : (isDark
                                          ? Colors.grey[500]
                                          : Colors.grey[400]),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                // Controls Section - Fixed width that fits all screens
                Container(
                  width: _getControlsWidth(screenWidth),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Custom Switch
                      GestureDetector(
                        onTap: () => onAlarmToggle(index, !alarm["enabled"]),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          width: isSmallScreen ? 44 : 48,
                          height: isSmallScreen ? 24 : 26,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: alarm["enabled"]
                                ? LinearGradient(
                                    colors: [
                                      Color(0xFF0b47b0),
                                      Color(0xFF011096),
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  )
                                : LinearGradient(
                                    colors: [
                                      isDark
                                          ? Colors.grey[700]!
                                          : Colors.grey[300]!,
                                      isDark
                                          ? Colors.grey[600]!
                                          : Colors.grey[400]!,
                                    ],
                                  ),
                            boxShadow: [
                              if (alarm["enabled"])
                                BoxShadow(
                                  color: Color(0xFF0b47b0).withOpacity(0.4),
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),
                            ],
                          ),
                          child: AnimatedAlign(
                            duration: Duration(milliseconds: 300),
                            alignment: alarm["enabled"]
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              margin: EdgeInsets.all(2),
                              width: isSmallScreen ? 20 : 22,
                              height: isSmallScreen ? 20 : 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: isSmallScreen ? 8 : 12),
                      // Delete Button - Smaller on small screens
                      IconButton(
                        onPressed: () => onAlarmDelete(index),
                        icon: Icon(
                          Icons.delete_outlined,
                          size: isSmallScreen ? 18 : 20,
                          color: isDark ? Colors.grey[500] : Colors.grey[500],
                        ),
                        padding: EdgeInsets.all(isSmallScreen ? 4 : 6),
                        constraints: BoxConstraints(
                          minWidth: isSmallScreen ? 36 : 40,
                          minHeight: isSmallScreen ? 36 : 40,
                        ),
                        splashRadius: isSmallScreen ? 18 : 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getDayChipColor(bool isDark) {
    return Color(0xFF0b47b0).withOpacity(isDark ? 0.6 : 0.8);
  }

  double _getControlsWidth(double screenWidth) {
    if (screenWidth < 340) {
      return 100; // Very small phones
    } else if (screenWidth < 360) {
      return 110; // Small phones
    } else if (screenWidth < 400) {
      return 120; // Normal phones
    } else {
      return 130; // Large phones and tablets
    }
  }
}
