import '../enums/priority.dart';
import '../interfaces/json_serializable.dart';

abstract class Task implements JsonSerializable {

  String title;
  Priority priority;
  DateTime? dueDate;
  bool isCompleted;

  Task({
    required this.title,
    required this.priority,
    this.dueDate,
    this.isCompleted = false,
  });


  void markAsCompleted();

}