import 'package:flutter/material.dart';
import 'package:providertask/theme/colors.dart';
import 'package:providertask/widgets/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskTile({required this.task, required this.onToggle, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.all(5),
      // REMOVED: color: ColorManager.darkOrange,
      decoration: BoxDecoration(
        color: ColorManager.darkOrange, // MOVED IT HERE
        border: Border.all(color: const Color(0xff2F0700), width: 2.0),
        borderRadius: BorderRadius.circular(30),
      ),
      child: ListTile(
        title: Text(task.title),
        subtitle: Text('ID: ${task.id}'),
        leading: Checkbox(
          checkColor: ColorManager.beige,
          activeColor: ColorManager.lightGreen,
          value: task.isCompleted,
          onChanged: (value) => onToggle(),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: onDelete,
        ),
      ),
    );
  }
}