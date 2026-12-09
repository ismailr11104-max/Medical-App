import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/specialties/domain/entities/specialty_entity.dart';
import 'package:medical_app/feature/specialties/domain/repo/specialty_repository.dart';

class GetSpecialtiesUseCase {
  final SpecialtyRepository _repository;

  GetSpecialtiesUseCase(this._repository);

  Future<Either<Failure, List<SpecialtyEntity>>> call() {
    return _repository.getSpecialties();
  }
}
