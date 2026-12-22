part of 'specialty_doctors_cubit.dart';

sealed class SpecialtyDoctorsState extends Equatable {
  const SpecialtyDoctorsState();

  @override
  List<Object?> get props => [];
}

class SpecialtyDoctorsInitial extends SpecialtyDoctorsState {
  const SpecialtyDoctorsInitial();
}

class SpecialtyDoctorsLoading extends SpecialtyDoctorsState {
  const SpecialtyDoctorsLoading();
}

class SpecialtyDoctorsSuccess extends SpecialtyDoctorsState {
  final List<DoctorEntity> doctors;

  const SpecialtyDoctorsSuccess(this.doctors);

  @override
  List<Object?> get props => [doctors];
}

class SpecialtyDoctorsError extends SpecialtyDoctorsState {
  final String message;

  const SpecialtyDoctorsError(this.message);

  @override
  List<Object?> get props => [message];
}
