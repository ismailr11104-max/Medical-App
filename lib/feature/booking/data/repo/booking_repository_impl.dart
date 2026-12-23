import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/error/failures.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booking_local_data_source.dart';
import 'package:medical_app/feature/booking/data/datasources/remote/booking_remote_data_source.dart';
import 'package:medical_app/feature/booking/data/model/appointment_model.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/domain/repo/booking_repository.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource _remoteDataSource;
  final BookingLocalDataSource _localDataSource;

  BookingRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<Failure, AppointmentEntity>> createAppointment({
    required String doctorId,
    required String patientId,
    required DateTime appointmentDate,
    required String appointmentTime,
  }) async {
    try {
      final response = await _remoteDataSource.createAppointment(
        doctorId: doctorId,
        patientId: patientId,
        appointmentDate: appointmentDate,
        appointmentTime: appointmentTime,
      );

      return Right(response);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, AppointmentEntity>> cancelAppointment({
    required String appointmentId,
  }) async {
    try {
      final response = await _remoteDataSource.cancelAppointment(
        appointmentId: appointmentId,
      );

      return Right(response);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<AppointmentEntity>>> getMyAppointments({
    required String patientId,
  }) async {
    try {
      final appointments = await _remoteDataSource.getMyAppointments(
        patientId: patientId,
      );

      try {
        await _localDataSource.cacheAppointments(
          patientId,
          appointments.map((appointment) => (appointment).toJson()).toList(),
        );
      } catch (e) {
        debugPrint('Failed to cache appointments: $e');
      }

      return Right(appointments);
    } on NetworkException catch (e) {
      try {
        final cachedAppointments = await _localDataSource.getCachedAppointments(
          patientId,
        );

        if (cachedAppointments != null) {
          final appointments = cachedAppointments
              .map(AppointmentModel.fromJson)
              .toList();

          return Right(appointments);
        }
      } catch (e) {
        debugPrint('Failed to read appointments cache: $e');
      }

      return Left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
