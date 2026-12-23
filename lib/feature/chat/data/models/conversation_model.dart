import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/feature/chat/domain/entities/conversation_entity.dart';

class ConversationModel extends ConversationEntity {
  const ConversationModel({
    required super.id,
    required super.patientId,
    required super.doctorId,
    super.lastMessage,
    super.lastMessageAt,
    required super.createdAt,
    super.doctor,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    final doctorJson = json['doctor'] as Map<String, dynamic>?;

    return ConversationModel(
      id: json['id'] as String,
      patientId: json['patient_id'] as String,
      doctorId: json['doctor_id'] as String,
      lastMessage: json['last_message'] as String?,
      lastMessageAt: json['last_message_at'] != null
          ? DateTime.parse(json['last_message_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      doctor: doctorJson != null ? DoctorModel.fromJson(doctorJson) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient_id': patientId,
      'doctor_id': doctorId,
      'last_message': lastMessage,
      'last_message_at': lastMessageAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      if (doctor != null && doctor is DoctorModel)
        'doctor': (doctor as DoctorModel).toJson(),
    };
  }
}
