import 'package:flutter/material.dart';
import 'task_service.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final _service = TaskService();

  @override
  Widget build(BuildContext context) {
    final tasks = _service.getTasks();

    return Scaffold(
      appBar: AppBar(title: const Text('Your Tasks')),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return ListTile(
            title: Text(task.title),
            trailing: Icon(
              task.completed ? Icons.check_circle : Icons.radio_button_unchecked,
              color: task.completed ? Colors.green : Colors.grey,
            ),
          );
        },
      ),
    );
  }
}
