import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class ProfileRepository {
  Future<Either<Failure, UserEntity>> getProfile();

  Future<Either<Failure, UserEntity>> updateProfile({required UserEntity user});

  Future<Either<Failure, UserEntity>> uploadProfileImage({
    required XFile image,
  });
}
