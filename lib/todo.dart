import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:providertask/theme/colors.dart';
import 'package:providertask/theme/textStyles.dart';
import 'package:providertask/todo_cubit.dart';
import 'package:providertask/todo_state.dart';
import 'package:providertask/widgets/taskTile.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoCubit(),
      child: const _TodoView(),
    );
  }
}

class _TodoView extends StatelessWidget {
  const _TodoView();

  
  void _showAddTaskDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("New Task"),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: "Enter task title"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final title = controller.text.trim();
                if (title.isNotEmpty) {
                  context.read<TodoCubit>().addTask(title);
                  Navigator.pop(dialogContext); // close dialog
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.beige,
      appBar: AppBar(
        backgroundColor: ColorManager.green,
        centerTitle: true,
        title: Text(
          "To Do List",
          style: TextStyles.title,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorManager.lightOrange, 
                borderRadius: BorderRadius.circular(30),
              ),
              child: BlocBuilder<TodoCubit, TodoState>(
                builder: (context, state) {
                  if (state is! TodoLoaded) {
                    return const Center(child: Text("No tasks yet. Add one!"));
                  }

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "Completed: ${state.numOfCompletedTasks}",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "Uncompleted: ${state.numOfUncompletedTasks}",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      
                      Expanded(
                        child: state.tasks.isEmpty
                            ? const Center(child: Text("No tasks yet."))
                            : ListView.builder(
                                itemCount: state.tasks.length,
                                itemBuilder: (context, index) {
                                  final task = state.tasks[index];
                                  return TaskTile(
                                    task: task,
                                    onToggle: () => context.read<TodoCubit>().toggleTask(task.id),
                                    onDelete: () => context.read<TodoCubit>().deleteTask(task.id),
                                  );
                                },
                              ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: ElevatedButton(
              onPressed: () => _showAddTaskDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.darkOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              ),
              child: Text(
                "Add Task",
                style: TextStyles.task,
              ),
            ),
          ),
        ],
      ),
    );
  }
}