import 'normal_task.dart';
import '../enums/priority.dart';

class UrgentTask extends normalTask {
  UrgentTask({
    required String title,
    required Priority priority,
    DateTime? dueDate,
    bool isCompleted = false,
  }) : super(
          title: title,
          priority: priority,
          dueDate: dueDate,
          isCompleted: isCompleted,
        );

  factory UrgentTask.fromJson(Map<String, dynamic> json) {
    return UrgentTask(
      title: json['title'] as String,
      priority: Priority.values.firstWhere(
        (p) => p.name == json['priority'],
        orElse: () => Priority.medium,
      ),
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      isCompleted: json['isCompleted'] ?? false,
    );
  }

  @override
  void markAsCompleted() {
    isCompleted = true;
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'priority': priority.toString().split('.').last,
      'dueDate': dueDate?.toIso8601String(),
      'isCompleted': isCompleted,
      'type': 'urgent',
    };
  }
}