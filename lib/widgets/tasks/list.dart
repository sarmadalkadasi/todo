import 'package:flutter/material.dart';
import 'package:todo/controllers/task.dart';
import 'package:todo/widgets/tasks/item.dart';

class TasksList extends StatelessWidget {
  const TasksList({super.key, required this.controller});

  final TaskController controller;

  @override
  Widget build(BuildContext context) {
    final tasks = controller.tasks;

    return Column(
      children: [
        SizedBox(
          height: 40,
          child: TextButton.icon(
            icon: Icon(
              controller.isAsc ? Icons.arrow_downward : Icons.arrow_upward,
            ),
            label: Text(
              controller.isAsc ? "Sort ascending" : "Sort descending",
            ),
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(12),
                ),
              ),
            ),
            onPressed: controller.changeSortOrder,
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (ctx, index) => TasksItem(
              key: ValueKey(tasks[index].title),
              task: tasks[index],
              controller: controller,
            ),
          ),
        ),
      ],
    );
  }
}
