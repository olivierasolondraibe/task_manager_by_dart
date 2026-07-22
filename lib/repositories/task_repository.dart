import 'repository.dart';
import '../enums/priority.dart';
import '../models/normal_task.dart';
import '../models/task.dart';
import '../models/urgent_task.dart';

import 'dart:convert';
import 'dart:io';

class taskRepository implements Repository<Task> {
  final String filePath;

  taskRepository(this.filePath);

  @override
  Future<void> save(List<Task> tasks) async {
    final jsonList = tasks.map((task) => task.toJson()).toList();
    final jsonString = jsonEncode(jsonList);
    final file = File(filePath);
    await file.writeAsString(jsonString);
  }

  @override
  Future<List<Task>> getAll() async {
    final file = File(filePath);
    if (!await file.exists()) {
      return [];
    }

    final jsonString = await file.readAsString();
    final List<dynamic> jsonList = jsonDecode(jsonString);

    return jsonList.map<Task>((json) {
      final type = json['type'] as String?;
      if (type == 'urgent') {
        return UrgentTask.fromJson(json);
      }
      return normalTask.fromJson(json);
    }).toList();
  }

  @override
  Future<void> add(Task item) async {
    final tasks = await getAll();
    tasks.add(item);
    await save(tasks);
  }

  @override
  Future<void> remove(Task item) async {
    final tasks = await getAll();
    tasks.removeWhere((task) => task.title == item.title);
    await save(tasks);
  }

  @override
  Future<void> update(Task oldItem, Task newItem) async {
    final tasks = await getAll();
    final index = tasks.indexWhere((task) => task.title == oldItem.title);
    if (index != -1) {
      tasks[index] = newItem;
      await save(tasks);
    }
  }

  @override
  Future<void> clear() async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}