import 'package:flutter/material.dart';

class WorldClockTab extends StatelessWidget {
  final DateTime now;
  final String Function(DateTime) formatTime;
  final bool isDark;
  final Color cardColor;

  const WorldClockTab({
    Key? key,
    required this.now,
    required this.formatTime,
    required this.isDark,
    required this.cardColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    final isTablet = screenWidth > 600;

    final cities = [
      {
        'name': 'India',
        'time': formatTime(now.add(Duration(hours: 5, minutes: 30))),
        'offset': '+5.5',
        'flag': '🇮🇳',
      },
      {
        'name': 'New York',
        'time': formatTime(now.subtract(Duration(hours: 5))),
        'offset': '-5',
        'flag': '🇺🇸',
      },
      {
        'name': 'London',
        'time': formatTime(now.add(Duration(hours: 1))),
        'offset': '+1',
        'flag': '🇬🇧',
      },
      {
        'name': 'Tokyo',
        'time': formatTime(now.add(Duration(hours: 9))),
        'offset': '+9',
        'flag': '🇯🇵',
      },
      {
        'name': 'Sydney',
        'time': formatTime(now.add(Duration(hours: 11))),
        'offset': '+11',
        'flag': '🇦🇺',
      },
      {
        'name': 'Dubai',
        'time': formatTime(now.add(Duration(hours: 4))),
        'offset': '+4',
        'flag': '🇦🇪',
      },
      {
        'name': 'Paris',
        'time': formatTime(now.add(Duration(hours: 1))),
        'offset': '+1',
        'flag': '🇫🇷',
      },
    ];

    return Column(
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
                'World Clock',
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
                  '${cities.length}',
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

        // Cities List
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 16 : 20,
              vertical: 8,
            ),
            itemCount: cities.length,
            itemBuilder: (context, index) {
              final city = cities[index];
              return _buildCityCard(
                city: city,
                isDark: isDark,
                isSmallScreen: isSmallScreen,
                isTablet: isTablet,
                isFirst: index == 0, // Highlight India
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCityCard({
    required Map<String, dynamic> city,
    required bool isDark,
    required bool isSmallScreen,
    required bool isTablet,
    bool isFirst = false,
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
          color: isFirst
              ? Color(0xFF0b47b0).withOpacity(0.6) // Highlight border for India
              : (isDark ? Colors.grey[700]! : Colors.grey[200]!),
          width: isFirst ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Handle city tap for details
          },
          child: Padding(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
            child: Row(
              children: [
                // Flag and City Info
                Expanded(
                  flex: 3,
                  child: Row(
                    children: [
                      // Flag - Increased size
                      Container(
                        width: isSmallScreen ? 48 : 56, // Increased from 40/48
                        height: isSmallScreen ? 48 : 56, // Increased from 40/48
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark ? Colors.grey[800] : Colors.grey[100],
                          boxShadow: [
                            if (isFirst)
                              BoxShadow(
                                color: Color(0xFF0b47b0).withOpacity(0.3),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            city['flag']!,
                            style: TextStyle(
                              fontSize: isSmallScreen
                                  ? 22
                                  : 26, // Increased from 18/20
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: isSmallScreen ? 12 : 16),
                      // City Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              city['name']!,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 16 : 18,
                                fontWeight: isFirst
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${city['offset']!}h',
                              style: TextStyle(
                                fontSize: isSmallScreen ? 12 : 14,
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? Colors.grey[400]
                                    : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Time Section
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        city['time']!,
                        style: TextStyle(
                          fontSize: isTablet ? 24 : (isSmallScreen ? 18 : 20),
                          fontWeight: FontWeight.w300,
                          color: isDark ? Colors.white : Colors.black87,
                          height: 1.1,
                        ),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 4),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF0b47b0), Color(0xFF011096)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _getTimeDifference(city['offset']!),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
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

  String _getTimeDifference(String offset) {
    try {
      final now = DateTime.now();
      final isPositive = offset.startsWith('+');

      // Handle decimal offsets like +5.5 for India
      final hoursStr = isPositive ? offset.substring(1) : offset;
      final hours = double.tryParse(hoursStr) ?? 0.0;

      final difference = isPositive ? hours : -hours;
      final localHour = now.hour;
      final otherHour = (localHour + difference) % 24;

      if (difference == 0) return 'Same time';
      if (otherHour > localHour) return 'Ahead';
      if (otherHour < localHour) return 'Behind';
      return 'Same time';
    } catch (e) {
      return 'Same time'; // Fallback in case of any error
    }
  }
}
