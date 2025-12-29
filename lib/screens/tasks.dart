import 'package:flutter/material.dart';
import 'package:todo/controllers/task.dart';
import 'package:todo/widgets/tasks/empty_list.dart';
import 'package:todo/widgets/tasks/list.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final _taskController = TaskController();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _taskController,
      builder: (ctx, child) => Scaffold(
        appBar: AppBar(
          title: const Text("Don't Postpone Today's Work"),
          centerTitle: true,
        ),
        body: _taskController.tasks.isNotEmpty
            ? TasksList(controller: _taskController)
            : const EmptyList(),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _taskController.showTaskForm(
            context,
            'Add Task',
            _taskController.addTask,
            null,
          ),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
