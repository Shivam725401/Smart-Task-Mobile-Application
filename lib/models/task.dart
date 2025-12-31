class Task {
  final String title;
  final String category;
  bool isCompleted;
  final DateTime createdAt;
  final DateTime reminderTime;

  Task({
    required this.title,
    required this.category,
    this.isCompleted = false,
    DateTime? createdAt,
    required this.reminderTime,
  }) : createdAt = createdAt ?? DateTime.now();

  // 🔹 Convert Task → Map (for local storage)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'reminderTime': reminderTime.toIso8601String(),
    };
  }

  // 🔹 Convert Map → Task (from local storage)
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'],
      category: map['category'],
      isCompleted: map['isCompleted'],
      createdAt: DateTime.parse(map['createdAt']),
      reminderTime: DateTime.parse(map['reminderTime']),
    );
  }
}
