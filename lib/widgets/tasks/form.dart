import 'package:flutter/material.dart';
import 'package:todo/models/task.dart';

class TaskForm extends StatefulWidget {
  const TaskForm({
    super.key,
    required this.onSave,
    required this.formTitle,
    this.task,
  });
  final Function(Task task) onSave;
  final String formTitle;
  final Task? task;

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  String _title = '', _details = '';
  Importance _importance = Importance.medium;
  late bool _isDone;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _title = widget.task!.title;
      _details = widget.task!.details ?? '';
      _importance = widget.task!.importance;
      _isDone = widget.task!.isDone;
    } else {
      _isDone = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(
        widget.formTitle,
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            TextFormField(
              initialValue: _title,
              maxLength: 50,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: 'Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Title is required';
                }
                return null;
              },
              onSaved: (value) {
                _title = value!;
              },
            ),
            DropdownButtonFormField(
              initialValue: _importance,
              isExpanded: true,
              borderRadius: BorderRadius.circular(12),
              items: Importance.values
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      alignment: Alignment.center,
                      child: Text(item.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _importance = value!;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Importance is required';
                }
                return null;
              },
            ),
            TextFormField(
              initialValue: _details,
              maxLines: 5,
              maxLength: 255,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: 'Details ...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onSaved: (value) {
                _details = value ?? '';
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            _formKey.currentState!.save();
            widget.onSave(
              Task(
                title: _title.trim(),
                importance: _importance,
                isDone: _isDone,
                details: _details.trim(),
              ),
            );
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
