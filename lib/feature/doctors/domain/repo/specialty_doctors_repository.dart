import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class SpecialtyDoctorsRepository {
  Stream<List<DoctorEntity>> watchDoctors();

  Future<Either<Failure, List<DoctorEntity>>> getDoctorsBySpecialty(
    String specialtyId,
  );

  Future<Either<Failure, List<DoctorEntity>>> refreshDoctorsBySpecialty(
    String specialtyId,
  );
}
