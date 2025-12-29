import 'package:flutter/material.dart';
import 'package:todo/models/task.dart';
import 'package:todo/widgets/tasks/form.dart';

class TaskController extends ChangeNotifier {
  TaskController();

  final List<Task> _currentTasks = [];
  bool isAsc = true;

  List<Task> get tasks {
    final sortedTasks = List.of(_currentTasks);
    sortedTasks.sort(
      (a, b) => isAsc ? a.title.compareTo(b.title) : b.title.compareTo(a.title),
    );
    return sortedTasks;
  }

  void changeSortOrder() {
    isAsc = !isAsc;
    notifyListeners();
  }

  Color taskColor(BuildContext context, Importance importance) {
    final colorScheme = Theme.of(context).colorScheme;
    switch (importance) {
      case Importance.low:
        return colorScheme.primaryContainer.withGreen(250);
      case Importance.medium:
        return colorScheme.errorContainer.withGreen(245);
      case Importance.high:
        return colorScheme.errorContainer;
    }
  }

  void toggleTask(Task task) {
    final int taskIndex = _currentTasks.indexOf(task);
    if (taskIndex != -1) {
      final updatedTask = Task(
        title: task.title,
        importance: task.importance,
        isDone: !task.isDone,
        details: task.details,
      );
      _currentTasks[taskIndex] = updatedTask;
      notifyListeners();
    }
  }

  void onEdit(BuildContext context, Task oldTask, Task newTask) {
    final int taskIndex = _currentTasks.indexOf(oldTask);
    if (taskIndex != -1) {
      _currentTasks[taskIndex] = newTask;
      messageLine(
        context,
        'Task "${newTask.title}" Edited',
        SnackBarAction(
          label: 'unDo',
          onPressed: () {
            _currentTasks[taskIndex] = oldTask;
            notifyListeners();
          },
        ),
      );
      notifyListeners();
    }
  }

  void onRemove(BuildContext context, Task task) {
    final int taskIndex = _currentTasks.indexOf(task);
    if (taskIndex != -1) {
      _currentTasks.removeAt(taskIndex);
      messageLine(
        context,
        'Task "${task.title}" Removed',
        SnackBarAction(
          label: 'unDo',
          onPressed: () {
            _currentTasks.insert(taskIndex, task);
            notifyListeners();
          },
        ),
      );
      notifyListeners();
    }
  }

  void addTask(Task task) {
    _currentTasks.add(task);
    notifyListeners();
  }

  void showTaskForm(
    BuildContext context,
    String title,
    Function(Task task) onSave,
    Task? taskToEdit,
  ) {
    showDialog(
      context: context,
      builder: (ctx) =>
          TaskForm(onSave: onSave, formTitle: title, task: taskToEdit),
    );
  }

  void messageLine(BuildContext context, String msg, SnackBarAction? action) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        action: action,
        duration: Duration(seconds: 4),
      ),
    );
    notifyListeners();
  }
}
