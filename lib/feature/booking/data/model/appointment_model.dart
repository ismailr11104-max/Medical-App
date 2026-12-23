import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';

class AppointmentModel extends AppointmentEntity {
  const AppointmentModel({
    required super.id,
    required super.patientId,
    required super.doctorId,
    required super.appointmentDate,
    required super.appointmentTime,
    required super.status,
    super.notes,
    super.createdAt,
    super.updatedAt,
    super.doctor,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    final doctorJson = json['doctor'];

    return AppointmentModel(
      id: json['id'].toString(),
      patientId: json['patient_id'].toString(),
      doctorId: json['doctor_id'].toString(),
      appointmentDate: DateTime.parse(json['appointment_date'].toString()),
      appointmentTime: json['appointment_time'].toString(),
      status: json['status'].toString(),
      notes: json['notes'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'].toString())
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'].toString())
          : null,
      doctor: doctorJson is Map<String, dynamic>
          ? DoctorModel.fromJson(doctorJson)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'doctorId': doctorId,
      'appointmentDate': appointmentDate,
      'appointmentTime': appointmentTime,
      'status': status,
      'notes': notes,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'doctor': doctor,
    };
  }
}
