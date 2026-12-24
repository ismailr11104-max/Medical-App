import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/error_handler.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/feature/auth/data/data_source/session_data_source.dart';
import 'package:medical_app/feature/profile/data/datasource/profile_remote_data_source.dart';
import 'package:medical_app/feature/profile/data/datasource/profile_storage_data_source.dart';
import 'package:medical_app/feature/profile/domain/repo/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;
  final ProfileStorageDataSource _storageDataSource;
  final SessionDataSource _sessionDataSource;

  ProfileRepositoryImpl(
    this._remoteDataSource,
    this._storageDataSource,
    this._sessionDataSource,
  );

  @override
  Future<Either<Failure, UserEntity>> getProfile() async {
    try {
      final currentUser = _sessionDataSource.getCurrentUser();

      if (currentUser == null) {
        return const Left(Failure('User not authenticated', 'unauthenticated'));
      }

      final response = await _remoteDataSource.getProfile(currentUser.id);

      if (response == null) {
        return const Left(Failure('Profile not found', 'not_found'));
      }

      final profile = UserModel.fromJson(response);

      return Right(
        UserModel(
          id: profile.id,
          email: profile.email,
          displayName: profile.displayName,
          photoUrl: profile.photoUrl,
          phoneNumber: profile.phoneNumber,
          dateOfBirth: profile.dateOfBirth,
          gender: profile.gender,
          bloodType: profile.bloodType,
          isEmailVerified: currentUser.isEmailVerified,
          createdAt: profile.createdAt,
        ),
      );
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    required UserEntity user,
  }) async {
    try {
      final currentUser = _sessionDataSource.getCurrentUser();

      if (currentUser == null) {
        return const Left(Failure('User not authenticated', 'unauthenticated'));
      }

      final response = await _remoteDataSource.updateProfile(
        userId: currentUser.id,
        data: {
          'full_name': user.displayName,
          'phone': user.phoneNumber,
          'date_of_birth': user.dateOfBirth?.toIso8601String().split('T').first,
          'gender': user.gender,
          'blood_type': user.bloodType,
        },
      );

      final profile = UserModel.fromJson(response);

      return Right(
        UserModel(
          id: profile.id,
          email: profile.email,
          displayName: profile.displayName,
          photoUrl: profile.photoUrl,
          phoneNumber: profile.phoneNumber,
          dateOfBirth: profile.dateOfBirth,
          gender: profile.gender,
          bloodType: profile.bloodType,
          isEmailVerified: currentUser.isEmailVerified,
          createdAt: profile.createdAt,
        ),
      );
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> uploadProfileImage({
    required XFile image,
  }) async {
    try {
      final currentUser = _sessionDataSource.getCurrentUser();

      if (currentUser == null) {
        return const Left(Failure('User not authenticated', 'unauthenticated'));
      }

      final imageUrl = await _storageDataSource.uploadProfileImage(
        userId: currentUser.id,
        image: image,
      );

      // Save image URL in profiles table
      final response = await _remoteDataSource.updateProfile(
        userId: currentUser.id,
        data: {'avatar_url': imageUrl},
      );

      final profile = UserModel.fromJson(response);

      return Right(
        UserModel(
          id: profile.id,
          email: profile.email,
          displayName: profile.displayName,
          photoUrl: profile.photoUrl,
          phoneNumber: profile.phoneNumber,
          dateOfBirth: profile.dateOfBirth,
          gender: profile.gender,
          bloodType: profile.bloodType,
          isEmailVerified: currentUser.isEmailVerified,
          createdAt: profile.createdAt,
        ),
      );
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
