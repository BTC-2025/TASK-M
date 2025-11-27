// reminder_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class ReminderScreen extends StatefulWidget {
  @override
  _ReminderScreenState createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  List<Reminder> _reminders = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  bool _isImportant = false;
  ReminderCategory _selectedCategory = ReminderCategory.personal;

  @override
  void initState() {
    super.initState();
    _loadSampleReminders();
  }

  void _loadSampleReminders() {
    setState(() {
      _reminders = [
        Reminder(
          id: '1',
          title: 'Team Meeting',
          note: 'Weekly sprint planning',
          dateTime: DateTime.now().add(Duration(hours: 2)),
          isImportant: true,
          category: ReminderCategory.work,
          isCompleted: false,
        ),
        Reminder(
          id: '2',
          title: 'Buy Groceries',
          note: 'Milk, Eggs, Bread, Fruits',
          dateTime: DateTime.now().add(Duration(days: 1)),
          isImportant: false,
          category: ReminderCategory.personal,
          isCompleted: false,
        ),
        Reminder(
          id: '3',
          title: 'Dentist Appointment',
          note: 'Regular checkup',
          dateTime: DateTime.now().add(Duration(days: 2)),
          isImportant: true,
          category: ReminderCategory.health,
          isCompleted: false,
        ),
        Reminder(
          id: '4',
          title: 'Pay Electricity Bill',
          note: 'Due by end of month',
          dateTime: DateTime.now().add(Duration(days: 5)),
          isImportant: false,
          category: ReminderCategory.finance,
          isCompleted: true,
        ),
      ];
    });
  }

  void _showAddReminderDialog() {
    _titleController.clear();
    _noteController.clear();
    _selectedDate = DateTime.now();
    _selectedTime = TimeOfDay.now();
    _isImportant = false;
    _selectedCategory = ReminderCategory.personal;

    showDialog(context: context, builder: (context) => _buildReminderDialog());
  }

  Widget _buildReminderDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? Colors.grey[900]! : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Dialog(
      backgroundColor: backgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications_active,
                  color: Color(0xFF0b47b0),
                  size: 28,
                ),
                SizedBox(width: 12),
                Text(
                  'New Reminder',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),

            // Title Field
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: textColor.withOpacity(0.7)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Color(0xFF0b47b0), width: 2),
                ),
              ),
              style: TextStyle(color: textColor, fontSize: 16),
            ),
            SizedBox(height: 16),

            // Note Field
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Note (optional)',
                labelStyle: TextStyle(color: textColor.withOpacity(0.7)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Color(0xFF0b47b0), width: 2),
                ),
              ),
              style: TextStyle(color: textColor, fontSize: 16),
            ),
            SizedBox(height: 20),

            // Date & Time Selection
            Row(
              children: [
                Expanded(
                  child: _buildDateTimeCard(
                    icon: Icons.calendar_today,
                    label: 'Date',
                    value: DateFormat('MMM dd, yyyy').format(_selectedDate),
                    onTap: _selectDate,
                    isDark: isDark,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildDateTimeCard(
                    icon: Icons.access_time,
                    label: 'Time',
                    value: _selectedTime.format(context),
                    onTap: _selectTime,
                    isDark: isDark,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Category Selection
            _buildCategorySection(isDark, textColor),
            SizedBox(height: 20),

            // Important Toggle
            _buildImportantToggle(isDark, textColor),
            SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveReminder,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF0b47b0),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                    child: Text(
                      'Save Reminder',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeCard({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[800] : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: Colors.grey[600]),
                SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection(bool isDark, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ReminderCategory.values.map((category) {
            final isSelected = _selectedCategory == category;
            return ChoiceChip(
              label: Text(
                category.name.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : textColor,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                });
              },
              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
              selectedColor: Color(0xFF0b47b0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildImportantToggle(bool isDark, Color textColor) {
    return Row(
      children: [
        Icon(
          Icons.flag,
          color: _isImportant ? Colors.red : Colors.grey,
          size: 20,
        ),
        SizedBox(width: 12),
        Text(
          'Mark as Important',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
        Spacer(),
        Switch(
          value: _isImportant,
          onChanged: (value) {
            setState(() {
              _isImportant = value;
            });
          },
          activeColor: Colors.red,
          activeTrackColor: Colors.red.withOpacity(0.3),
        ),
      ],
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: Color(0xFF0b47b0)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: Color(0xFF0b47b0)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _saveReminder() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter a title for the reminder'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final reminder = Reminder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      note: _noteController.text.trim(),
      dateTime: DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      ),
      isImportant: _isImportant,
      category: _selectedCategory,
      isCompleted: false,
    );

    setState(() {
      _reminders.add(reminder);
    });

    Navigator.of(context).pop();
    HapticFeedback.mediumImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder added successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _toggleReminderCompletion(int index) {
    setState(() {
      _reminders[index] = _reminders[index].copyWith(
        isCompleted: !_reminders[index].isCompleted,
      );
    });
    HapticFeedback.lightImpact();
  }

  void _deleteReminder(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Reminder?'),
        content: Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _reminders.removeAt(index);
              });
              Navigator.of(context).pop();
              HapticFeedback.mediumImpact();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Delete'),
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
    final textColor = isDark ? Colors.white : Colors.black87;

    final pendingReminders = _reminders.where((r) => !r.isCompleted).toList();
    final completedReminders = _reminders.where((r) => r.isCompleted).toList();

    return Scaffold(
      backgroundColor: backgroundColor,
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddReminderDialog,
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
          child: Icon(Icons.add, size: 28),
        ),
      ),
      body: Column(
        children: [
          // Header
          Padding(
            padding: EdgeInsets.fromLTRB(24, 60, 24, 20),
            child: Row(
              children: [
                Text(
                  'Reminders',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: textColor,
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
                    '${pendingReminders.length}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.grey[300] : Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Reminders List
          Expanded(
            child: _reminders.isEmpty
                ? _buildEmptyState(isDark)
                : CustomScrollView(
                    slivers: [
                      // Pending Reminders
                      if (pendingReminders.isNotEmpty)
                        SliverPadding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => _buildReminderCard(
                                reminder: pendingReminders[index],
                                index: _reminders.indexOf(
                                  pendingReminders[index],
                                ),
                                isDark: isDark,
                                cardColor: cardColor,
                              ),
                              childCount: pendingReminders.length,
                            ),
                          ),
                        ),

                      // Completed Header
                      if (completedReminders.isNotEmpty)
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                          sliver: SliverToBoxAdapter(
                            child: Text(
                              'Completed',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: textColor.withOpacity(0.7),
                              ),
                            ),
                          ),
                        ),

                      // Completed Reminders
                      if (completedReminders.isNotEmpty)
                        SliverPadding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => _buildReminderCard(
                                reminder: completedReminders[index],
                                index: _reminders.indexOf(
                                  completedReminders[index],
                                ),
                                isDark: isDark,
                                cardColor: cardColor,
                              ),
                              childCount: completedReminders.length,
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0b47b0), Color(0xFF011096)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_none,
              size: 50,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'No Reminders',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.grey[800],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Tap + to add your first reminder',
            style: TextStyle(
              fontSize: 16,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderCard({
    required Reminder reminder,
    required int index,
    required bool isDark,
    required Color cardColor,
  }) {
    final isOverdue =
        reminder.dateTime.isBefore(DateTime.now()) && !reminder.isCompleted;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.1 : 0.05),
            blurRadius: 15,
            offset: Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isOverdue
              ? Colors.red.withOpacity(0.3)
              : (isDark ? Colors.grey[700]! : Colors.grey[200]!),
          width: isOverdue ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _toggleReminderCompletion(index),
          onLongPress: () => _deleteReminder(index),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                // Checkbox
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: reminder.isCompleted ? Colors.green : Colors.grey,
                      width: 2,
                    ),
                    color: reminder.isCompleted
                        ? Colors.green
                        : Colors.transparent,
                  ),
                  child: reminder.isCompleted
                      ? Icon(Icons.check, size: 16, color: Colors.white)
                      : null,
                ),
                SizedBox(width: 16),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (reminder.isImportant && !reminder.isCompleted)
                            Icon(Icons.flag, size: 16, color: Colors.red),
                          if (reminder.isImportant && !reminder.isCompleted)
                            SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              reminder.title,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : Colors.black87,
                                decoration: reminder.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: Colors.grey,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (reminder.note.isNotEmpty) ...[
                        SizedBox(height: 4),
                        Text(
                          reminder.note,
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                            decoration: reminder.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getCategoryColor(
                                reminder.category,
                                isDark,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              reminder.category.name.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.access_time,
                            size: 14,
                            color: isOverdue ? Colors.red : Colors.grey,
                          ),
                          SizedBox(width: 4),
                          Text(
                            DateFormat(
                              'MMM dd, hh:mm a',
                            ).format(reminder.dateTime),
                            style: TextStyle(
                              fontSize: 12,
                              color: isOverdue
                                  ? Colors.red
                                  : (isDark
                                        ? Colors.grey[400]
                                        : Colors.grey[600]),
                              fontWeight: isOverdue
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                          if (isOverdue) ...[
                            SizedBox(width: 8),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: Colors.red.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                'OVERDUE',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ],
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

  Color _getCategoryColor(ReminderCategory category, bool isDark) {
    switch (category) {
      case ReminderCategory.work:
        return Color(0xFF0b47b0);
      case ReminderCategory.personal:
        return Colors.green;
      case ReminderCategory.health:
        return Colors.red;
      case ReminderCategory.finance:
        return Colors.orange;
      case ReminderCategory.shopping:
        return Colors.purple;
      default:
        return isDark ? Colors.grey[700]! : Colors.grey[500]!;
    }
  }
}

enum ReminderCategory { work, personal, health, finance, shopping }

class Reminder {
  final String id;
  final String title;
  final String note;
  final DateTime dateTime;
  final bool isImportant;
  final ReminderCategory category;
  final bool isCompleted;

  Reminder({
    required this.id,
    required this.title,
    required this.note,
    required this.dateTime,
    required this.isImportant,
    required this.category,
    required this.isCompleted,
  });

  Reminder copyWith({
    String? title,
    String? note,
    DateTime? dateTime,
    bool? isImportant,
    ReminderCategory? category,
    bool? isCompleted,
  }) {
    return Reminder(
      id: id,
      title: title ?? this.title,
      note: note ?? this.note,
      dateTime: dateTime ?? this.dateTime,
      isImportant: isImportant ?? this.isImportant,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
