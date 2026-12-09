import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/repo/doctor_repository.dart';

class GetTopRatedDoctorsUseCase {
  final DoctorRepository _repository;

  GetTopRatedDoctorsUseCase(this._repository);

  Future<Either<Failure, List<DoctorEntity>>> call() {
    return _repository.getTopRatedDoctors();
  }
}
