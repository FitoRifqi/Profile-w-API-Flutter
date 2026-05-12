import 'package:flutter_auth_login_api/models/task_model.dart';
import 'package:flutter_auth_login_api/services/api_service.dart';
import 'package:fpdart/fpdart.dart';

class TaskRepository {
  final apiService = ApiService();

  Future<Either<String, List<TaskModel>>> getTasks() async {
    try {
      final result = await apiService.getTasks();
      return Right(result);
    } catch (e) {
      return Left('Gagal memuat data task: $e');
    }
  }

  Future<Either<String, TaskModel>> createTask(TaskModel task) async {
    try {
      final result = await apiService.createTask(task);
      return Right(result);
    } catch (e) {
      return Left('Gagal menambahkan task: $e');
    }
  }

  Future<Either<String, TaskModel>> updateTask(int id, TaskModel task) async {
    try {
      final result = await apiService.updateTask(id, task);
      return Right(result);
    } catch (e) {
      return Left('Gagal mengupdate task: $e');
    }
  }

  Future<Either<String, void>> deleteTask(int id) async {
    try {
      await apiService.deleteTask(id);
      return const Right(null);
    } catch (e) {
      return Left('Gagal menghapus task: $e');
    }
  }
}
