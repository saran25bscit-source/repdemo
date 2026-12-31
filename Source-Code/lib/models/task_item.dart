class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    required this.priority,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String description;
  final String deadline;
  final String priority;
  final bool isCompleted;

  TaskItem copyWith({
    String? title,
    String? description,
    String? deadline,
    String? priority,
    bool? isCompleted,
  }) =>
      TaskItem(
        id: id,
        title: title ?? this.title,
        description: description ?? this.description,
        deadline: deadline ?? this.deadline,
        priority: priority ?? this.priority,
        isCompleted: isCompleted ?? this.isCompleted,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'deadline': deadline,
        'priority': priority,
        'isCompleted': isCompleted,
      };

  factory TaskItem.fromJson(Map<String, dynamic> json) => TaskItem(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        deadline: json['deadline'] as String? ?? '',
        priority: json['priority'] as String? ?? 'Medium',
        isCompleted: json['isCompleted'] as bool? ?? false,
      );
}
