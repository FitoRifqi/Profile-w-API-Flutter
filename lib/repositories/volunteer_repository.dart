import 'package:flutter_auth_login_api/models/volunteer_model.dart';
import 'package:flutter_auth_login_api/services/api_service.dart';
import 'package:fpdart/fpdart.dart';

class VolunteerRepository {
  final apiService = ApiService();

  Future<Either<String, List<VolunteerModel>>> getVolunteers() async {
    try {
      final result = await apiService.getVolunteers();
      return Right(result);
    } catch (e) {
      return Left('Gagal memuat data volunteer: $e');
    }
  }

  Future<Either<String, VolunteerModel>> createVolunteer(
    VolunteerModel volunteer,
  ) async {
    try {
      final result = await apiService.createVolunteer(volunteer);
      return Right(result);
    } catch (e) {
      return Left('Gagal menambahkan volunteer: $e');
    }
  }

  Future<Either<String, VolunteerModel>> updateVolunteer(
    int id,
    VolunteerModel volunteer,
  ) async {
    try {
      final result = await apiService.updateVolunteer(id, volunteer);
      return Right(result);
    } catch (e) {
      return Left('Gagal mengupdate volunteer: $e');
    }
  }

  Future<Either<String, void>> deleteVolunteer(int id) async {
    try {
      await apiService.deleteVolunteer(id);
      return const Right(null);
    } catch (e) {
      return Left('Gagal menghapus volunteer: $e');
    }
  }
}
