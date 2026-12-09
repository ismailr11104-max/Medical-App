import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/repo/doctor_repository.dart';

class GetDoctorByIdUseCase {
  final DoctorRepository _repository;

  GetDoctorByIdUseCase(this._repository);

  Future<Either<Failure, DoctorEntity>> call(String doctorId) {
    return _repository.getDoctorById(doctorId);
  }
}
