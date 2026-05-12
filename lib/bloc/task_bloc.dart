import 'package:flutter_auth_login_api/models/task_model.dart';
import 'package:flutter_auth_login_api/repositories/task_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final repository = TaskRepository();

  TaskBloc() : super(TaskInitial()) {
    on<LoadTasks>((event, emit) async {
      emit(TaskLoading());
      final result = await repository.getTasks();
      result.fold(
        (error) => emit(TaskError(error)),
        (data) => emit(TaskLoaded(data)),
      );
    });

    on<CreateTaskEvent>((event, emit) async {
      emit(TaskLoading());
      final result = await repository.createTask(event.task);
      result.fold(
        (error) => emit(TaskError(error)),
        (_) => emit(TaskSuccess('Task berhasil ditambahkan')),
      );
    });

    on<UpdateTaskEvent>((event, emit) async {
      emit(TaskLoading());
      final result = await repository.updateTask(event.id, event.task);
      result.fold(
        (error) => emit(TaskError(error)),
        (_) => emit(TaskSuccess('Task berhasil diperbarui')),
      );
    });

    on<DeleteTaskEvent>((event, emit) async {
      emit(TaskLoading());
      final result = await repository.deleteTask(event.id);
      result.fold(
        (error) => emit(TaskError(error)),
        (_) => emit(TaskSuccess('Task berhasil dihapus')),
      );
    });
  }
}
