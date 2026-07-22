import 'package:task_manager_cli/task_manager_cli.dart';
import 'package:test/test.dart';

import 'package:test/test.dart';

import 'package:task_manager_cli/models/normal_task.dart';
import 'package:task_manager_cli/enums/priority.dart';
import 'package:task_manager_cli/repositories/task_repository.dart';

void main() {
  test('Une nouvelle tâche est non terminée', () {
    final normaltask = normalTask(
      title: 'Apprendre Dart',
      priority: Priority.medium,
    );

    expect(normaltask.isCompleted, false);
  });

  test('markCompleted change completed à true', () {
    final normaltask = normalTask(
      title: 'Lire',
      priority: Priority.low,
    );

    normaltask.markAsCompleted();

    expect(normaltask.isCompleted, true);
  });

  test('toJson retourne une Map avec les bonnes clés et valeurs', () {
    final normaltask = normalTask(
      title: 'Faire du sport',
      priority: Priority.high,
      dueDate: DateTime(2023, 12, 31),
    );

    final json = normaltask.toJson();

    expect(json['title'], 'Faire du sport');
    expect(json['priority'], 'high');
    expect(json['dueDate'], '2023-12-31T00:00:00.000');
    expect(json['isCompleted'], false);
  });

  test('Sauvegarde et lecture JSON', () async {
    final repository = taskRepository('test/tasks.json');

    final task = normalTask(
      title: 'Test JSON',
      priority: Priority.medium,
    );

    await repository.save([task]);

    final tasks = await repository.getAll();

    expect(tasks.length, 1);
    expect(tasks.first.title, 'Test JSON');
  });

  test('Suppression d\'une tâche', () async {
    final repository = taskRepository('test/tasks.json');

    final task = normalTask(
      title: 'Supprimer',
      priority: Priority.low,
    );

    await repository.clear();

    await repository.add(task);

    var tasks = await repository.getAll();

    expect(tasks.length, 1);

    await repository.remove(task);

    tasks = await repository.getAll();

    expect(tasks.length, 0);
  });

  test('addTask ajoute une tâche', () async {

    final repository = taskRepository('test/tasks.json');

    final service = taskServiceImpl(repository);

    final task = normalTask(
      title: 'Service Test',
      priority: Priority.medium,
    );

    await service.addTask(task);

    final tasks = await service.getAllTasks();

    expect(tasks.any((t) => t.title == 'Service Test'), true);
  });
}
