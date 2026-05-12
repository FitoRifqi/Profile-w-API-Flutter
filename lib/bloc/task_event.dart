part of 'task_bloc.dart';

@immutable
sealed class TaskEvent {}

class LoadTasks extends TaskEvent {}

class CreateTaskEvent extends TaskEvent {
  final TaskModel task;
  CreateTaskEvent(this.task);
}

class UpdateTaskEvent extends TaskEvent {
  final int id;
  final TaskModel task;
  UpdateTaskEvent(this.id, this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final int id;
  DeleteTaskEvent(this.id);
}
