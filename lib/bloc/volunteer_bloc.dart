import 'package:flutter_auth_login_api/models/volunteer_model.dart';
import 'package:flutter_auth_login_api/repositories/volunteer_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'volunteer_event.dart';
part 'volunteer_state.dart';

class VolunteerBloc extends Bloc<VolunteerEvent, VolunteerState> {
  final repository = VolunteerRepository();

  VolunteerBloc() : super(VolunteerInitial()) {
    on<LoadVolunteers>((event, emit) async {
      emit(VolunteerLoading());
      final result = await repository.getVolunteers();
      result.fold(
        (error) => emit(VolunteerError(error)),
        (data) => emit(VolunteerLoaded(data)),
      );
    });

    on<CreateVolunteerEvent>((event, emit) async {
      emit(VolunteerLoading());
      final result = await repository.createVolunteer(event.volunteer);
      result.fold(
        (error) => emit(VolunteerError(error)),
        (_) => emit(VolunteerSuccess('Volunteer berhasil ditambahkan')),
      );
    });

    on<UpdateVolunteerEvent>((event, emit) async {
      emit(VolunteerLoading());
      final result = await repository.updateVolunteer(
        event.id,
        event.volunteer,
      );
      result.fold(
        (error) => emit(VolunteerError(error)),
        (_) => emit(VolunteerSuccess('Volunteer berhasil diperbarui')),
      );
    });

    on<DeleteVolunteerEvent>((event, emit) async {
      emit(VolunteerLoading());
      final result = await repository.deleteVolunteer(event.id);
      result.fold(
        (error) => emit(VolunteerError(error)),
        (_) => emit(VolunteerSuccess('Volunteer berhasil dihapus')),
      );
    });
  }
}
