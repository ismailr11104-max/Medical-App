import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/profile/domain/repo/profile_repository.dart';

class GetProfileUseCase {
  final ProfileRepository _repository;

  GetProfileUseCase(this._repository);

  Future<Either<Failure, UserEntity>> call() {
    return _repository.getProfile();
  }
}
