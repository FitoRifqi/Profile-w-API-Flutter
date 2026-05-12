part of 'volunteer_bloc.dart';

@immutable
sealed class VolunteerState {}

class VolunteerInitial extends VolunteerState {}

class VolunteerLoading extends VolunteerState {}

class VolunteerLoaded extends VolunteerState {
  final List<VolunteerModel> volunteers;
  VolunteerLoaded(this.volunteers);
}

class VolunteerSuccess extends VolunteerState {
  final String message;
  VolunteerSuccess(this.message);
}

class VolunteerError extends VolunteerState {
  final String message;
  VolunteerError(this.message);
}
