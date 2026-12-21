part of 'top_doctor_cubit.dart';

sealed class TopDoctorState {}

final class TopDoctorInitial extends TopDoctorState {}

final class TopDoctorLoading extends TopDoctorState {}

final class TopDoctorSuccess extends TopDoctorState {
  final List<DoctorEntity> doctors;

  TopDoctorSuccess(this.doctors);
}

final class TopDoctorError extends TopDoctorState {
  final String message;

  TopDoctorError(this.message);
}
