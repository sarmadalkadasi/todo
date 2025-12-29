import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo/controllers/task.dart';
import 'package:todo/models/task.dart';

class TasksItem extends StatefulWidget {
  const TasksItem({super.key, required this.task, required this.controller});
  final Task task;
  final TaskController controller;

  @override
  State<TasksItem> createState() => _TasksItemState();
}

class _TasksItemState extends State<TasksItem> {
  bool isSelected = false;

  bool get _hasDetails {
    return widget.task.details != null &&
        widget.task.details!.trim().isNotEmpty;
  }

  void _onSelectTask() {
    setState(() {
      isSelected = !isSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = widget.task.isDone
        ? Theme.of(context).listTileTheme.tileColor
        : widget.controller.taskColor(context, widget.task.importance);

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (ctx, child) => Card.filled(
        color: cardColor,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          spacing: 8,
          children: [
            ListTile(
              minVerticalPadding: 28,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: Text(
                widget.task.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              leading: Checkbox(
                value: widget.task.isDone,
                onChanged: (val) => widget.controller.toggleTask(widget.task),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      widget.controller.showTaskForm(
                        context,
                        'Edit Task',
                        (updatedTask) => widget.controller.onEdit(
                          context,
                          widget.task,
                          updatedTask,
                        ),
                        widget.task,
                      );
                    },
                    icon: const Icon(Icons.edit),
                  ),
                  IconButton(
                    onPressed: () =>
                        widget.controller.onRemove(context, widget.task),
                    icon: const Icon(CupertinoIcons.trash),
                  ),
                ],
              ),
              onTap: _onSelectTask,
            ),
            if (isSelected && _hasDetails)
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, bottom: 20),
                child: Text(
                  widget.task.details!,
                  textAlign: TextAlign.center,
                  maxLines: 8,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
