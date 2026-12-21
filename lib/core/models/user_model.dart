import 'package:medical_app/core/entities/user_entity.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    super.displayName,
    super.photoUrl,
    super.phoneNumber,
    super.dateOfBirth,
    super.gender,
    super.bloodType,
    required super.isEmailVerified,
    required super.createdAt,
  });

  // Supabase Auth
  factory UserModel.fromSupaBaseUser(User user) {
    return UserModel(
      id: user.id,
      email: user.email ?? '',
      isEmailVerified: user.emailConfirmedAt != null,
      createdAt: DateTime.parse(user.createdAt),
      displayName:
          user.userMetadata?['full_name'] ??
          user.userMetadata?['display_name'] ??
          user.userMetadata?['name'],
      phoneNumber: user.phone,
      photoUrl:
          user.userMetadata?['avatar_url'] ?? user.userMetadata?['photo_url'],
    );
  }

  // Supabase profiles table
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String? ?? '',
      displayName: json['full_name'] as String?,
      photoUrl: json['avatar_url'] as String?,
      phoneNumber: json['phone'] as String?,
      dateOfBirth: json['date_of_birth'] != null
          ? DateTime.parse(json['date_of_birth'] as String)
          : null,
      gender: json['gender'] as String?,
      bloodType: json['blood_type'] as String?,
      isEmailVerified: false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  // All fields
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': displayName,
      'email': email,
      'phone': phoneNumber,
      'avatar_url': photoUrl,
      'date_of_birth': dateOfBirth?.toIso8601String().split('T').first,
      'gender': gender,
      'blood_type': bloodType,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // Editable profile fields only
  Map<String, dynamic> toUpdateJson() {
    return {
      'full_name': displayName,
      'phone': phoneNumber,
      'date_of_birth': dateOfBirth?.toIso8601String().split('T').first,
      'gender': gender,
      'blood_type': bloodType,
    };
  }
}
