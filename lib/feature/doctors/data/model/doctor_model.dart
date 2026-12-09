import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';

class DoctorModel extends DoctorEntity {
  const DoctorModel({
    required super.id,
    super.specialtyId,
    required super.fullName,
    super.jobTitle,
    super.avatarUrl,
    super.rating,
    super.about,
    super.consultationFee,
    super.createdAt,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] as String,
      specialtyId: json['specialty_id'] as String?,
      fullName: json['full_name'] as String,
      jobTitle: json['job_title'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      about: json['about'] as String?,
      consultationFee: (json['consultation_fee'] as num?)?.toDouble(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }
}
