// profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserProfile _userProfile = UserProfile();
  bool _isEditing = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // App settings
  bool _isDarkMode = true;
  bool _isHapticFeedback = true;
  bool _isSoundEnabled = true;
  String _selectedTheme = 'System';
  String _selectedLanguage = 'English';
  String _selectedTimeFormat = '12-hour';

  final List<String> _themes = ['System', 'Light', 'Dark', 'Auto'];
  final List<String> _languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Chinese',
  ];
  final List<String> _timeFormats = ['12-hour', '24-hour'];

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  void _loadUserProfile() {
    setState(() {
      _userProfile = UserProfile(
        name: 'John Doe',
        email: 'john.doe@example.com',
        joinDate: DateTime(2024, 1, 15),
        alarmCount: 42,
        reminderCount: 18,
        focusSessions: 156,
        avatarUrl: '',
      );
      _nameController.text = _userProfile.name;
      _emailController.text = _userProfile.email;
    });
  }

  void _toggleEditMode() {
    setState(() {
      _isEditing = !_isEditing;
      if (!_isEditing) {
        // Save changes
        _userProfile = _userProfile.copyWith(
          name: _nameController.text,
          email: _emailController.text,
        );
        _showSnackBar('Profile updated successfully');
      }
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Color(0xFF0b47b0),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showThemeSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildThemeSelector(),
    );
  }

  void _showLanguageSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildLanguageSelector(),
    );
  }

  void _showTimeFormatSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildTimeFormatSelector(),
    );
  }

  Widget _buildThemeSelector() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? Colors.grey[900]! : Colors.white;

    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Select Theme',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          ..._themes.map(
            (theme) => ListTile(
              leading: Icon(_getThemeIcon(theme), color: Color(0xFF0b47b0)),
              title: Text(
                theme,
                style: TextStyle(
                  fontWeight: _selectedTheme == theme
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              trailing: _selectedTheme == theme
                  ? Icon(Icons.check, color: Color(0xFF0b47b0))
                  : null,
              onTap: () {
                setState(() {
                  _selectedTheme = theme;
                });
                Navigator.pop(context);
                _showSnackBar('Theme changed to $theme');
              },
            ),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? Colors.grey[900]! : Colors.white;

    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Select Language',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          ..._languages.map(
            (language) => ListTile(
              title: Text(
                language,
                style: TextStyle(
                  fontWeight: _selectedLanguage == language
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              trailing: _selectedLanguage == language
                  ? Icon(Icons.check, color: Color(0xFF0b47b0))
                  : null,
              onTap: () {
                setState(() {
                  _selectedLanguage = language;
                });
                Navigator.pop(context);
                _showSnackBar('Language changed to $language');
              },
            ),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildTimeFormatSelector() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? Colors.grey[900]! : Colors.white;

    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Time Format',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          ..._timeFormats.map(
            (format) => ListTile(
              leading: Icon(Icons.access_time, color: Color(0xFF0b47b0)),
              title: Text(
                format,
                style: TextStyle(
                  fontWeight: _selectedTimeFormat == format
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              trailing: _selectedTimeFormat == format
                  ? Icon(Icons.check, color: Color(0xFF0b47b0))
                  : null,
              onTap: () {
                setState(() {
                  _selectedTimeFormat = format;
                });
                Navigator.pop(context);
                _showSnackBar('Time format changed to $format');
              },
            ),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }

  IconData _getThemeIcon(String theme) {
    switch (theme) {
      case 'System':
        return Icons.computer;
      case 'Light':
        return Icons.light_mode;
      case 'Dark':
        return Icons.dark_mode;
      case 'Auto':
        return Icons.brightness_auto;
      default:
        return Icons.palette;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? Colors.grey[900] : Colors.grey[50];
    final cardColor = isDark ? Colors.grey[800]! : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header with Profile
            SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(24),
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
                ),
                child: Column(
                  children: [
                    // Avatar and Edit Button
                    Stack(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Color(0xFF0b47b0), Color(0xFF011096)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF0b47b0).withOpacity(0.3),
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: _userProfile.avatarUrl.isNotEmpty
                              ? CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    _userProfile.avatarUrl,
                                  ),
                                  radius: 50,
                                )
                              : Icon(
                                  Icons.person,
                                  size: 40,
                                  color: Colors.white,
                                ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: _toggleEditMode,
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Color(0xFF0b47b0),
                                shape: BoxShape.circle,
                                border: Border.all(color: cardColor, width: 3),
                              ),
                              child: Icon(
                                _isEditing ? Icons.check : Icons.edit,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),

                    // Name and Email
                    if (_isEditing) ...[
                      TextField(
                        controller: _nameController,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                      SizedBox(height: 8),
                      TextField(
                        controller: _emailController,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ] else ...[
                      Text(
                        _userProfile.name,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        _userProfile.email,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                    SizedBox(height: 16),

                    // Join Date
                    Text(
                      'Member since ${DateFormat('MMM yyyy').format(_userProfile.joinDate)}',
                      style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            ),

            // Statistics
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  'Statistics',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(
                      icon: Icons.alarm,
                      value: _userProfile.alarmCount.toString(),
                      label: 'Alarms',
                      color: Colors.orange,
                    ),
                    _buildStatItem(
                      icon: Icons.notifications,
                      value: _userProfile.reminderCount.toString(),
                      label: 'Reminders',
                      color: Colors.green,
                    ),
                    _buildStatItem(
                      icon: Icons.timer,
                      value: _userProfile.focusSessions.toString(),
                      label: 'Focus Sessions',
                      color: Color(0xFF0b47b0),
                    ),
                  ],
                ),
              ),
            ),

            // Settings Header
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),
            ),

            // Settings Options
            SliverList(
              delegate: SliverChildListDelegate([
                _buildSettingsSection(
                  title: 'Appearance',
                  isDark: isDark,
                  cardColor: cardColor,
                  children: [
                    _buildSettingsItem(
                      icon: Icons.palette,
                      title: 'Theme',
                      subtitle: _selectedTheme,
                      isDark: isDark,
                      onTap: _showThemeSelector,
                    ),
                    _buildSettingsItem(
                      icon: Icons.language,
                      title: 'Language',
                      subtitle: _selectedLanguage,
                      isDark: isDark,
                      onTap: _showLanguageSelector,
                    ),
                    _buildSettingsItem(
                      icon: Icons.access_time,
                      title: 'Time Format',
                      subtitle: _selectedTimeFormat,
                      isDark: isDark,
                      onTap: _showTimeFormatSelector,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                _buildSettingsSection(
                  title: 'Preferences',
                  isDark: isDark,
                  cardColor: cardColor,
                  children: [
                    _buildToggleItem(
                      icon: Icons.vibration,
                      title: 'Haptic Feedback',
                      subtitle: 'Vibrate on interactions',
                      value: _isHapticFeedback,
                      isDark: isDark,
                      onChanged: (value) {
                        setState(() {
                          _isHapticFeedback = value;
                        });
                        HapticFeedback.mediumImpact();
                      },
                    ),
                    _buildToggleItem(
                      icon: Icons.volume_up,
                      title: 'Sounds',
                      subtitle: 'Play alarm and timer sounds',
                      value: _isSoundEnabled,
                      isDark: isDark,
                      onChanged: (value) {
                        setState(() {
                          _isSoundEnabled = value;
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 16),
                _buildSettingsSection(
                  title: 'Support',
                  isDark: isDark,
                  cardColor: cardColor,
                  children: [
                    _buildSettingsItem(
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      subtitle: 'Get help with the app',
                      isDark: isDark,
                      onTap: () {
                        _showSnackBar('Help & Support');
                      },
                    ),
                    _buildSettingsItem(
                      icon: Icons.star_outline,
                      title: 'Rate App',
                      subtitle: 'Share your experience',
                      isDark: isDark,
                      onTap: () {
                        _showSnackBar('Rate App');
                      },
                    ),
                    _buildSettingsItem(
                      icon: Icons.share,
                      title: 'Share App',
                      subtitle: 'Tell your friends',
                      isDark: isDark,
                      onTap: () {
                        _showSnackBar('Share App');
                      },
                    ),
                    _buildSettingsItem(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      subtitle: 'How we handle your data',
                      isDark: isDark,
                      onTap: () {
                        _showSnackBar('Privacy Policy');
                      },
                    ),
                  ],
                ),
                SizedBox(height: 32),

                // Sign Out Button
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  child: ElevatedButton(
                    onPressed: () {
                      _showLogoutDialog();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.withOpacity(0.1),
                      foregroundColor: Colors.red,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Sign Out',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 32),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildSettingsSection({
    required String title,
    required bool isDark,
    required Color cardColor,
    required List<Widget> children,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.1 : 0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey[300] : Colors.grey[700],
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xFF0b47b0).withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Color(0xFF0b47b0), size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
      trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
      onTap: onTap,
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required bool isDark,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xFF0b47b0).withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Color(0xFF0b47b0), size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Color(0xFF0b47b0),
        activeTrackColor: Color(0xFF0b47b0).withOpacity(0.3),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Sign Out?'),
        content: Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel', style: TextStyle(color: Colors.grey[600])),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showSnackBar('Signed out successfully');
              // Add actual sign out logic here
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}

class UserProfile {
  final String name;
  final String email;
  final DateTime joinDate;
  final int alarmCount;
  final int reminderCount;
  final int focusSessions;
  final String avatarUrl;

  UserProfile({
    this.name = '',
    this.email = '',
    DateTime? joinDate,
    this.alarmCount = 0,
    this.reminderCount = 0,
    this.focusSessions = 0,
    this.avatarUrl = '',
  }) : joinDate = joinDate ?? DateTime.now();

  UserProfile copyWith({
    String? name,
    String? email,
    DateTime? joinDate,
    int? alarmCount,
    int? reminderCount,
    int? focusSessions,
    String? avatarUrl,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      joinDate: joinDate ?? this.joinDate,
      alarmCount: alarmCount ?? this.alarmCount,
      reminderCount: reminderCount ?? this.reminderCount,
      focusSessions: focusSessions ?? this.focusSessions,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
