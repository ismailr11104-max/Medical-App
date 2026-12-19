import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/profile/domain/repo/profile_repository.dart';

class UploadProfileImageUseCase {
  final ProfileRepository _repository;

  UploadProfileImageUseCase(this._repository);

  Future<Either<Failure, UserEntity>> call({required XFile image}) {
    return _repository.uploadProfileImage(image: image);
  }
}
