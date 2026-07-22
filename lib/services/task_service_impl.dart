import '../interfaces/task_service.dart';
import '../models/task.dart';
import '../repositories/repository.dart';

class taskServiceImpl implements TaskService {
  final Repository<Task> repository;

  taskServiceImpl(this.repository);

  @override
  Future<void> addTask(Task task) async {
    await repository.add(task);
  }

  @override
  Future<void> removeTask(Task task) async {
    await repository.remove(task);
  }

  @override
  Future<void> updateTask(Task oldTask, Task newTask) async {
    await repository.update(oldTask, newTask);
  }

  @override
  Future<void> markTaskAsCompleted(Task task) async {
    task.markAsCompleted();
    await repository.update(task, task);
  }

  @override
  Future<List<Task>> getAllTasks() async {
    return await repository.getAll();
  }

  @override
  Future<List<Task>> sortTasksByPriority() async {
    final tasks = await getAllTasks();
    tasks.sort((a, b) => a.priority.index.compareTo(b.priority.index));
    return tasks;
  }

  @override
  Future<List<Task>> sortTasksByDueDate() async {
    final tasks = await getAllTasks();
    tasks.sort((a, b) => (a.dueDate ?? DateTime(9999)).compareTo(b.dueDate ?? DateTime(9999)));
    return tasks;
  }
}