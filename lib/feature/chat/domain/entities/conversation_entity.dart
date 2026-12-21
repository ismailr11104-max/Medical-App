import 'package:equatable/equatable.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';

class ConversationEntity extends Equatable {
  final String id;
  final String patientId;
  final String doctorId;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final DateTime createdAt;
  final DoctorEntity? doctor;

  const ConversationEntity({
    required this.id,
    required this.patientId,
    required this.doctorId,
    this.lastMessage,
    this.lastMessageAt,
    required this.createdAt,
    this.doctor,
  });

  @override
  List<Object?> get props => [
    id,
    patientId,
    doctorId,
    lastMessage,
    lastMessageAt,
    createdAt,
    doctor,
  ];
}
