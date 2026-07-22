import '../models/task.dart';

abstract class TaskService {
  Future<void> addTask(Task task);
  Future<void> removeTask(Task task);
  Future<void> updateTask(Task oldTask, Task newTask);
  Future<void> markTaskAsCompleted(Task task);
  Future<List<Task>> getAllTasks();
  Future<List<Task>> sortTasksByPriority();
  Future<List<Task>> sortTasksByDueDate();
}