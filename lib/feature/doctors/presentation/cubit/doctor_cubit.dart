import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_doctor_by_id_usecase.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_doctors_by_specialty_usecase.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_doctors_usecase.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_top_rated_doctors_usecase.dart';
import 'package:medical_app/feature/doctors/domain/usecase/search_doctors_usecase.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/doctor_state.dart';

class DoctorCubit extends Cubit<DoctorState> {
  final GetDoctorsUseCase _getDoctorsUseCase;
  final GetDoctorsBySpecialtyUseCase _getDoctorsBySpecialtyUseCase;
  final GetDoctorByIdUseCase _getDoctorByIdUseCase;
  final SearchDoctorsUseCase _searchDoctorsUseCase;
  final GetTopRatedDoctorsUseCase _getTopRatedDoctorsUseCase;

  DoctorCubit(
    this._getDoctorsUseCase,
    this._getDoctorsBySpecialtyUseCase,
    this._getDoctorByIdUseCase,
    this._searchDoctorsUseCase,
    this._getTopRatedDoctorsUseCase,
  ) : super(const DoctorInitial());

  Future<void> getDoctors() async {
    emit(const DoctorLoading());

    final result = await _getDoctorsUseCase();

    result.fold(
      (failure) => emit(DoctorError(failure.message)),
      (doctors) => emit(DoctorSuccess(doctors)),
    );
  }

  Future<void> getDoctorsBySpecialty(String specialtyId) async {
    emit(const DoctorLoading());

    final result = await _getDoctorsBySpecialtyUseCase(specialtyId);

    result.fold(
      (failure) => emit(DoctorError(failure.message)),
      (doctors) => emit(DoctorSuccess(doctors)),
    );
  }

  Future<void> getDoctorById(String doctorId) async {
    emit(const DoctorLoading());

    final result = await _getDoctorByIdUseCase(doctorId);

    result.fold(
      (failure) => emit(DoctorError(failure.message)),
      (doctor) => emit(DoctorDetailsSuccess(doctor)),
    );
  }

  Future<void> searchDoctors(String query) async {
    emit(const DoctorLoading());

    final result = await _searchDoctorsUseCase(query);

    result.fold(
      (failure) => emit(DoctorError(failure.message)),
      (doctors) => emit(DoctorSuccess(doctors)),
    );
  }

  Future<void> getTopRatedDoctors() async {
    emit(const DoctorLoading());

    final result = await _getTopRatedDoctorsUseCase();

    result.fold(
      (failure) => emit(DoctorError(failure.message)),
      (doctors) => emit(DoctorSuccess(doctors)),
    );
  }
}
