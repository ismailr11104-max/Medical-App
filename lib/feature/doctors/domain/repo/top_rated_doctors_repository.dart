import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class TopRatedDoctorsRepository {
  Stream<List<DoctorEntity>> watchTopRatedDoctors();

  Future<Either<Failure, List<DoctorEntity>>> getTopRatedDoctors();

  Future<Either<Failure, List<DoctorEntity>>> refreshTopRatedDoctors();
}
