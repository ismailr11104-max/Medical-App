import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/specialties/domain/entities/specialty_entity.dart';

abstract class SpecialtyRepository {
  Future<Either<Failure, List<SpecialtyEntity>>> getSpecialties();

  Stream<List<SpecialtyEntity>> watchSpecialties();
}
