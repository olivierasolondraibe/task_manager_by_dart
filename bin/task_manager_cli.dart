import '../lib/enums/priority.dart';
import '../lib/models/urgent_task.dart';
import '../lib/models/normal_task.dart';

void main() {
  final task = 
    UrgentTask(
      title: 'Finish project',
      priority: Priority.high,
      dueDate: DateTime.now().add(Duration(days: 2)),
    );

  print('Task: ${task.title}');
  print('Priority: ${task.priority}');
  print('Due Date: ${task.dueDate}');

  final normaltask = 
    normalTask(
      title: 'Read a book',
      priority: Priority.medium,
      dueDate: DateTime.now().add(Duration(days: 5)),
    );

  print('Task: ${normaltask.title}');
  print('Priority: ${normaltask.priority}'); 
  print('Due Date: ${normaltask.dueDate}');


  final json = task.toJson();
  print('Serialized Task: $json');
}