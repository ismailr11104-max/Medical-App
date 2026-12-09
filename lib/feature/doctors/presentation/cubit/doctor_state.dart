import 'package:equatable/equatable.dart';
import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';

sealed class DoctorState extends Equatable {
  const DoctorState();

  @override
  List<Object?> get props => [];
}

class DoctorInitial extends DoctorState {
  const DoctorInitial();
}

class DoctorLoading extends DoctorState {
  const DoctorLoading();
}

class DoctorSuccess extends DoctorState {
  final List<DoctorEntity> doctors;

  const DoctorSuccess(this.doctors);

  @override
  List<Object?> get props => [doctors];
}

class DoctorDetailsSuccess extends DoctorState {
  final DoctorEntity doctor;

  const DoctorDetailsSuccess(this.doctor);

  @override
  List<Object?> get props => [doctor];
}

class DoctorError extends DoctorState {
  final String message;

  const DoctorError(this.message);

  @override
  List<Object?> get props => [message];
}
