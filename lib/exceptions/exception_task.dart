class TaskException extends Exception {
  final String message;

  TaskException(this.message);

  @override
  String toString() => 'TaskException: $message';
}

class TaskNotFoundException extends TaskException {
  TaskNotFoundException() : super('Task not found');
}