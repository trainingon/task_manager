import 'task_model.dart';

class TaskService {
  // Simulate a remote data source
  static final List<Task> _tasks = [
    Task(id: '1', title: 'Buy groceries'),
    Task(id: '2', title: 'Reply to emails'),
    Task(id: '3', title: 'Walk the dog'),
  ];

  List<Task> getTasks() {
    return _tasks;
  }
}
