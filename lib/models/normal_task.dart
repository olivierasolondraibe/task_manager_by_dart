import 'task.dart';
import '../interfaces/json_serializable.dart';
import '../enums/priority.dart';

class normalTask extends Task implements JsonSerializable {
  normalTask({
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

  factory normalTask.fromJson(Map<String, dynamic> json) {
    return normalTask(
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
      'type': 'normal',
    };
  }
}