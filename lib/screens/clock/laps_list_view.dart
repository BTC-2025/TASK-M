import 'package:flutter/material.dart';

class LapsListView extends StatelessWidget {
  final List<String> laps;
  final bool isDark;
  final Function(int) onDeleteLap;

  const LapsListView({
    Key? key,
    required this.laps,
    required this.isDark,
    required this.onDeleteLap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use ListView.builder instead of ListView.separated for simplicity
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: laps.length,
      itemBuilder: (context, index) {
        // Display laps in reverse order (newest first)
        final displayIndex = laps.length - 1 - index;
        final lapNumber = index + 1;
        final lapTime = laps[displayIndex];

        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Dismissible(
            key: Key('lap_$displayIndex'),
            direction: DismissDirection.endToStart,
            background: Container(
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white, size: 24),
            ),
            onDismissed: (_) => onDeleteLap(displayIndex),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDark ? Colors.grey[800]! : Colors.grey[300]!,
                ),
                color: isDark ? Colors.grey[900] : Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Lap $lapNumber',
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    lapTime,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Courier',
                      color: isDark ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
