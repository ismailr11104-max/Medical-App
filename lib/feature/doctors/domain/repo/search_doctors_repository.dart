import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class SearchDoctorsRepository {
  Future<Either<Failure, List<DoctorEntity>>> searchDoctors(String query);
}
