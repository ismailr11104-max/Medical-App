part of 'doctor_details_cubit.dart';

abstract class DoctorDetailsState {}

class DoctorDetailsInitial extends DoctorDetailsState {}

class DoctorDetailsLoading extends DoctorDetailsState {}

class DoctorDetailsSuccess extends DoctorDetailsState {
  final DoctorModel doctor;

  DoctorDetailsSuccess(this.doctor);
}

class DoctorDetailsError extends DoctorDetailsState {
  final String message;

  DoctorDetailsError(this.message);
}
