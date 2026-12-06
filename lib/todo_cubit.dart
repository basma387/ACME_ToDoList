import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:providertask/todo_state.dart';
import 'package:providertask/widgets/task.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitialState());

  final List<Task> _tasks = [];

  void addTask(String title) {
    _tasks.add(Task(id: DateTime.now().toString(), title: title));
    _updateState();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    
    // Toggle the completion status
    _tasks[index] = _tasks[index].copyWith(isCompleted: !_tasks[index].isCompleted);
    _updateState();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _updateState();
  }

  
  void _updateState() {
    
    final completed = _tasks.where((task) => task.isCompleted).length;
    
    final uncompleted = _tasks.where((task) => !task.isCompleted).length;

    emit(TodoLoaded(
      tasks: List.of(_tasks),
      numOfCompletedTasks: completed,
      numOfUncompletedTasks: uncompleted,
    ));
  }
}