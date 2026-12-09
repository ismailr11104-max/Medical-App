import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/repo/doctor_repository.dart';

class GetDoctorsBySpecialtyUseCase {
  final DoctorRepository _repository;

  GetDoctorsBySpecialtyUseCase(this._repository);

  Future<Either<Failure, List<DoctorEntity>>> call(String specialtyId) {
    return _repository.getDoctorsBySpecialty(specialtyId);
  }
}
