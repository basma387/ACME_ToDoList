import 'package:providertask/widgets/task.dart';

abstract class TodoState {}

class TodoInitialState extends TodoState {}

class TodoLoaded extends TodoState {
  final List<Task> tasks;
  final int numOfCompletedTasks;
  final int numOfUncompletedTasks;

  TodoLoaded({
    required this.tasks,
    required this.numOfCompletedTasks,
    required this.numOfUncompletedTasks,
  });
}