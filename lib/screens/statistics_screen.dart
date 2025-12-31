import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/task.dart';

class StatisticsScreen extends StatelessWidget {
  final List<Task> tasks;

  const StatisticsScreen({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final study = tasks.where((t) => t.category == "Study").length;
    final work = tasks.where((t) => t.category == "Work").length;
    final personal = tasks.where((t) => t.category == "Personal").length;

    final now = DateTime.now();
    final last7Days = List.generate(7, (i) {
      final day = now.subtract(Duration(days: i));
      return tasks.where((task) =>
      task.isCompleted &&
          task.createdAt.year == day.year &&
          task.createdAt.month == day.month &&
          task.createdAt.day == day.day).length;
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Statistics")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Task Category Distribution",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 3,
                  centerSpaceRadius: 40,
                  sections: [
                    _pieSection("Study", study, Colors.purple),
                    _pieSection("Work", work, Colors.teal),
                    _pieSection("Personal", personal, Colors.orange),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Weekly Productivity (Completed Tasks)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Column(
              children: List.generate(7, (index) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(last7Days[index].toString()),
                  ),
                  title: Text(
                    _dayLabel(now.subtract(Duration(days: index))),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  PieChartSectionData _pieSection(
      String title, int value, Color color) {
    return PieChartSectionData(
      color: color,
      value: value.toDouble(),
      title: "$value",
      radius: 60,
      titleStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  String _dayLabel(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }
}
