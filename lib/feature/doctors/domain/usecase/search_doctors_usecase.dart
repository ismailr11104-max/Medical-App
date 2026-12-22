import 'package:dartz/dartz.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/doctors/domain/repo/search_doctors_repository.dart';

class SearchDoctorsUseCase {
  final SearchDoctorsRepository _repository;

  SearchDoctorsUseCase(this._repository);

  Future<Either<Failure, List<DoctorEntity>>> call(String query) {
    return _repository.searchDoctors(query);
  }
}
