import 'package:flutter/material.dart';
import '../widgets/task_title.dart';
import '../models/task.dart';
import '../services/local_storage.dart';
import 'statistics_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final loadedTasks = await LocalStorage.loadTasks();
    setState(() {
      tasks = loadedTasks;
    });
  }

  void _addTask(
      String title,
      String category,
      DateTime reminderTime,
      ) {
    setState(() {
      tasks.add(
        Task(
          title: title,
          category: category,
          reminderTime: reminderTime,
        ),
      );
    });
    LocalStorage.saveTasks(tasks);
  }

  void _toggleTask(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
    LocalStorage.saveTasks(tasks);
  }

  void _deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
    LocalStorage.saveTasks(tasks);
  }

  Future<void> _showAddTaskDialog() async {
    final titleController = TextEditingController();
    String selectedCategory = "Study";

    DateTime selectedReminder =
    DateTime.now().add(const Duration(minutes: 1));

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration:
              const InputDecoration(labelText: "Task title"),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              items: const [
                DropdownMenuItem(
                    value: "Study", child: Text("Study")),
                DropdownMenuItem(
                    value: "Work", child: Text("Work")),
                DropdownMenuItem(
                    value: "Personal", child: Text("Personal")),
              ],
              onChanged: (v) => selectedCategory = v!,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.access_time),
              label:
              const Text("Pick Reminder Date & Time"),
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );
                if (date == null) return;

                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (time == null) return;

                selectedReminder = DateTime(
                  date.year,
                  date.month,
                  date.day,
                  time.hour,
                  time.minute,
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.trim().isNotEmpty) {
                _addTask(
                  titleController.text.trim(),
                  selectedCategory,
                  selectedReminder,
                );
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Task Planner"),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.onToggleTheme,
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      StatisticsScreen(tasks: tasks),
                ),
              );
            },
          ),
        ],
      ),
      body: tasks.isEmpty
          ? const Center(child: Text("No tasks added yet"))
          : ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) => Card(
          child: Row(
            children: [
              Expanded(
                child: TaskTitle(
                  title: tasks[index].title,
                  category: tasks[index].category,
                  isCompleted: tasks[index].isCompleted,
                  createdAt: tasks[index].createdAt,
                  reminderTime: tasks[index].reminderTime,
                  onTap: () => _toggleTask(index),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete,
                    color: Colors.red),
                onPressed: () =>
                    _deleteTask(index),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
