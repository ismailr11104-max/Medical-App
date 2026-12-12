import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/feature/doctor_details/domain/repo/doctor_details_repository.dart';

class GetDoctorDetailsUseCase {
  final DoctorDetailsRepository _repository;

  GetDoctorDetailsUseCase(this._repository);

  Future<Either<Failure, DoctorModel>> call(String doctorId) {
    return _repository.getDoctorDetails(doctorId);
  }
}
