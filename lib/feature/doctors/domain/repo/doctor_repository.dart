import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';

abstract class DoctorRepository {
  Future<Either<Failure, List<DoctorEntity>>> getDoctors();

  Future<Either<Failure, List<DoctorEntity>>> getDoctorsBySpecialty(
    String specialtyId,
  );

  Future<Either<Failure, DoctorEntity>> getDoctorById(String doctorId);

  Future<Either<Failure, List<DoctorEntity>>> searchDoctors(String query);
  Future<Either<Failure, List<DoctorEntity>>> getTopRatedDoctors();
}
