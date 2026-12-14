import 'package:equatable/equatable.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';

class AppointmentEntity extends Equatable {
  final String id;
  final String patientId;
  final String doctorId;

  final DateTime appointmentDate;
  final String appointmentTime;
  final String status;

  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  final DoctorEntity? doctor;

  const AppointmentEntity({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
    this.notes,
    this.createdAt,
    this.updatedAt,
    this.doctor,
  });

  @override
  List<Object?> get props => [
    id,
    patientId,
    doctorId,
    appointmentDate,
    appointmentTime,
    status,
    notes,
    createdAt,
    updatedAt,
    doctor,
  ];

  AppointmentEntity copyWith({String? status, DateTime? updatedAt}) {
    return AppointmentEntity(
      id: id,
      patientId: patientId,
      doctorId: doctorId,
      appointmentDate: appointmentDate,
      appointmentTime: appointmentTime,
      status: status ?? this.status,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      doctor: doctor,
    );
  }
}
