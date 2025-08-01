import 'package:flutter/material.dart';
import 'features/auth/auth_screen.dart';
import 'features/tasks/task_list_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const AuthScreen(),
      routes: {
        '/tasks': (context) => const TaskListScreen(),
      },
    );
  }
}
