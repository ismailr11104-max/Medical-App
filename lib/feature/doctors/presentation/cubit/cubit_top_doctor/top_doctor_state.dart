part of 'top_doctor_cubit.dart';

sealed class TopDoctorState extends Equatable {
  const TopDoctorState();

  @override
  List<Object?> get props => [];
}

final class TopDoctorInitial extends TopDoctorState {
  const TopDoctorInitial();
}

final class TopDoctorLoading extends TopDoctorState {
  const TopDoctorLoading();
}

final class TopDoctorSuccess extends TopDoctorState {
  final List<DoctorEntity> doctors;

  const TopDoctorSuccess(this.doctors);

  @override
  List<Object?> get props => [doctors];
}

final class TopDoctorError extends TopDoctorState {
  final String message;

  const TopDoctorError(this.message);

  @override
  List<Object?> get props => [message];
}
