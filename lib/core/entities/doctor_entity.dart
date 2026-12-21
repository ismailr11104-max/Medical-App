import 'package:equatable/equatable.dart';

class DoctorEntity extends Equatable {
  final String id;
  final String? specialtyId;
  final String fullName;
  final String? jobTitle;
  final String? avatarUrl;
  final double? rating;
  final String? about;
  final double? consultationFee;
  final DateTime? createdAt;

  const DoctorEntity({
    required this.id,
    this.specialtyId,
    required this.fullName,
    this.jobTitle,
    this.avatarUrl,
    this.rating,
    this.about,
    this.consultationFee,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    specialtyId,
    fullName,
    jobTitle,
    avatarUrl,
    rating,
    about,
    consultationFee,
    createdAt,
  ];
}
