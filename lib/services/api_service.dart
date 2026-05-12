import 'package:dio/dio.dart';
import 'package:flutter_auth_login_api/constants/app_constants.dart';
import 'package:flutter_auth_login_api/models/login_request_model.dart';
import 'package:flutter_auth_login_api/models/login_response_model.dart';
import 'package:flutter_auth_login_api/models/volunteer_model.dart';
import 'package:flutter_auth_login_api/models/task_model.dart';

class ApiService {
  final authURL = AppConstants.authUrl;
  final baseURL = AppConstants.baseUrl;
  final dio = Dio();

  // ==================== AUTH ====================
  Future<LoginResponseModel> login(LoginRequestModel requestBody) async {
    final response = await dio.post(
      '$authURL/auth/login',
      data: requestBody.toJson(),
    );
    return LoginResponseModel.fromJson(response.data);
  }

  // ==================== VOLUNTEER ====================
  Future<List<VolunteerModel>> getVolunteers() async {
    final response = await dio.get('$baseURL/api/volunteers');
    final List data = response.data['data'] ?? response.data;
    return data.map((json) => VolunteerModel.fromJson(json)).toList();
  }

  Future<VolunteerModel> createVolunteer(VolunteerModel volunteer) async {
    final response = await dio.post(
      '$baseURL/api/volunteers',
      data: volunteer.toJson(),
    );
    final json = response.data['data'] ?? response.data;
    return VolunteerModel.fromJson(json);
  }

  Future<VolunteerModel> updateVolunteer(int id, VolunteerModel volunteer) async {
    final response = await dio.put(
      '$baseURL/api/volunteers/$id',
      data: volunteer.toJson(),
    );
    final json = response.data['data'] ?? response.data;
    return VolunteerModel.fromJson(json);
  }

  Future<void> deleteVolunteer(int id) async {
    await dio.delete('$baseURL/api/volunteers/$id');
  }

  // ==================== TASK ====================
  Future<List<TaskModel>> getTasks() async {
    final response = await dio.get('$baseURL/api/tasks');
    final List data = response.data['data'] ?? response.data;
    return data.map((json) => TaskModel.fromJson(json)).toList();
  }

  Future<TaskModel> createTask(TaskModel task) async {
    final response = await dio.post(
      '$baseURL/api/tasks',
      data: task.toJson(),
    );
    final json = response.data['data'] ?? response.data;
    return TaskModel.fromJson(json);
  }

  Future<TaskModel> updateTask(int id, TaskModel task) async {
    final response = await dio.put(
      '$baseURL/api/tasks/$id',
      data: task.toJson(),
    );
    final json = response.data['data'] ?? response.data;
    return TaskModel.fromJson(json);
  }

  Future<void> deleteTask(int id) async {
    await dio.delete('$baseURL/api/tasks/$id');
  }
}
