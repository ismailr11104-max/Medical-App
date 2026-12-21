import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/models/doctor_model.dart';

abstract class DoctorDetailsRepository {
  Future<Either<Failure, DoctorModel>> getDoctorDetails(String doctorId);
}
