part of 'volunteer_bloc.dart';

@immutable
sealed class VolunteerEvent {}

class LoadVolunteers extends VolunteerEvent {}

class CreateVolunteerEvent extends VolunteerEvent {
  final VolunteerModel volunteer;
  CreateVolunteerEvent(this.volunteer);
}

class UpdateVolunteerEvent extends VolunteerEvent {
  final int id;
  final VolunteerModel volunteer;
  UpdateVolunteerEvent(this.id, this.volunteer);
}

class DeleteVolunteerEvent extends VolunteerEvent {
  final int id;
  DeleteVolunteerEvent(this.id);
}
