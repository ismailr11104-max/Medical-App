import 'package:medical_app/core/entities/doctor_entity.dart';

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
      specialtyId: (json['specialty_id'] ?? json['specialtyId']) as String?,
      fullName: (json['full_name'] ?? json['fullName']) as String,
      jobTitle: (json['job_title'] ?? json['jobTitle']) as String?,
      avatarUrl: (json['avatar_url'] ?? json['avatarUrl']) as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      about: json['about'] as String?,
      consultationFee:
          ((json['consultation_fee'] ?? json['consultationFee']) as num?)
              ?.toDouble(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'specialty_id': specialtyId,
      'full_name': fullName,
      'job_title': jobTitle,
      'avatar_url': avatarUrl,
      'rating': rating,
      'about': about,
      'consultation_fee': consultationFee,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
