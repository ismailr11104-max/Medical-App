import 'package:dartz/dartz.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/feature/doctor_details/data/datasources/doctor_details_remote_data_source.dart';
import 'package:medical_app/feature/doctor_details/domain/repo/doctor_details_repository.dart';

class DoctorDetailsRepositoryImpl implements DoctorDetailsRepository {
  final DoctorDetailsRemoteDataSource _remoteDataSource;

  DoctorDetailsRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, DoctorModel>> getDoctorDetails(String doctorId) async {
    try {
      final response = await _remoteDataSource.getDoctorDetails(doctorId);
      return Right(response);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
