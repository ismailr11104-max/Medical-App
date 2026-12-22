import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/doctors/domain/repo/specialty_doctors_repository.dart';

class GetSpecialtyDoctorsUseCase {
  final SpecialtyDoctorsRepository _repository;

  GetSpecialtyDoctorsUseCase(this._repository);

  Future<Either<Failure, List<DoctorEntity>>> call(String specialtyId) {
    return _repository.getDoctorsBySpecialty(specialtyId);
  }
}
