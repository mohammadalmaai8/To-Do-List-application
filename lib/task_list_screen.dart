import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<String> tasks = [];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      tasks = prefs.getStringList('tasks') ?? [];
    });
  }

  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('tasks', tasks);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('قائمة المهام')),
      body: tasks.isEmpty
          ? const Center(child: Text('لا توجد مهام بعد'))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final taskParts = tasks[index].split('||');
                final taskName = taskParts[0];
                final taskCategory =
                    taskParts.length > 1 ? taskParts[1] : 'شخصي';

                return ListTile(
                  title: Text(taskName),
                  subtitle: Text(taskCategory),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Color.fromARGB(255, 24, 4, 252)),
                    onPressed: () {
                      setState(() {
                        tasks.removeAt(index);
                      });
                      saveTasks();
                    },
                  ),
                );
              },
            ),
    );
  }
}
