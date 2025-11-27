import 'package:calendar_app/screens/clock/clock_screen.dart';
import 'package:calendar_app/screens/profile_screen.dart';
import 'package:calendar_app/screens/reminder_screen.dart';
import 'package:flutter/material.dart';
import 'calendar_screen.dart';

class NavigationScreen extends StatefulWidget {
  @override
  _NavigationScreenState createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    CalendarScreen(),
    ClockScreen(), // Clock screen
    ReminderScreen(), // Reminder screen placeholder
    ProfileScreen(), // Profile screen placeholder
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _screens[_selectedIndex],
          // Floating Bottom Navigation Bar positioned above content
          Positioned(
            left: 16,
            right: 16,
            bottom: 30,
            child: _FloatingBottomNavBar(
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
            ),
          ),
        ],
      ),
    );
  }
}

// Fully Floating Bottom Navigation Bar with Simple Selected State
class _FloatingBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const _FloatingBottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Container(
      height: isSmallScreen ? 62 : 68,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1a4fd8), Color(0xFF0a2eb8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          _FloatingNavItem(
            icon: Icons.calendar_today,
            label: 'Calendar',
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
            isSmallScreen: isSmallScreen,
          ),
          _FloatingNavItem(
            icon: Icons.access_time,
            label: 'Clock',
            isActive: currentIndex == 1,
            onTap: () => onTap(1),
            isSmallScreen: isSmallScreen,
          ),
          _FloatingNavItem(
            icon: Icons.alarm,
            label: 'Reminder',
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
            isSmallScreen: isSmallScreen,
          ),
          _FloatingNavItem(
            icon: Icons.person,
            label: 'Profile',
            isActive: currentIndex == 3,
            onTap: () => onTap(3),
            isSmallScreen: isSmallScreen,
          ),
        ],
      ),
    );
  }
}

class _FloatingNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final bool isSmallScreen;

  const _FloatingNavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.isSmallScreen,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 2 : 3,
              vertical: isSmallScreen ? 4 : 6,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(isSmallScreen ? 5 : 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive
                        ? Colors.white.withOpacity(0.2)
                        : Colors.transparent,
                  ),
                  child: Icon(
                    icon,
                    size: isSmallScreen ? 20 : 22,
                    color: isActive
                        ? Colors.white
                        : Colors.white.withOpacity(0.8),
                  ),
                ),
                SizedBox(height: isSmallScreen ? 2 : 3),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 9 : 10,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive
                        ? Colors.white
                        : Colors.white.withOpacity(0.9),
                    height: 1.0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
