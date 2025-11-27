import 'package:flutter/material.dart';
import '../widgets/calendar_widget.dart';

class CalendarScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: CalendarWidget()),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          // TODO: Open add event/reminder screen
        },
      ),
    );
  }
}
