import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TaskTitle extends StatelessWidget {
  final String title;
  final String category;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime reminderTime;
  final VoidCallback onTap;

  const TaskTitle({
    super.key,
    required this.title,
    required this.category,
    required this.isCompleted,
    required this.createdAt,
    required this.reminderTime,
    required this.onTap,
  });

  String _formatReminder(DateTime time) {
    final now = DateTime.now();
    final dateFormat = DateFormat('dd MMM yyyy');
    final timeFormat = DateFormat('hh:mm a');

    if (DateUtils.isSameDay(time, now)) {
      return "Today • ${timeFormat.format(time)}";
    } else if (DateUtils.isSameDay(
        time, now.add(const Duration(days: 1)))) {
      return "Tomorrow • ${timeFormat.format(time)}";
    } else {
      return "${dateFormat.format(time)} • ${timeFormat.format(time)}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        isCompleted
            ? Icons.check_circle
            : Icons.radio_button_unchecked,
        color: isCompleted ? Colors.green : Colors.orange,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          decoration:
          isCompleted ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 📂 Category
          Text(
            category,
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 4),

          // ⏰ Reminder time (IMPORTANT)
          Row(
            children: [
              const Icon(Icons.notifications_active,
                  size: 14, color: Colors.redAccent),
              const SizedBox(width: 4),
              Text(
                "Reminder: ${_formatReminder(reminderTime)}",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 2),

          // 📅 Created time (smaller)
          Text(
            "Added: ${DateFormat('dd MMM • hh:mm a').format(createdAt)}",
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
