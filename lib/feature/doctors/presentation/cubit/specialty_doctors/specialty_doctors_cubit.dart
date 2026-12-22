import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/repo/specialty_doctors_repository.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_doctors_by_specialty_usecase.dart';

part 'specialty_doctors_state.dart';

class SpecialtyDoctorsCubit extends Cubit<SpecialtyDoctorsState> {
  final GetSpecialtyDoctorsUseCase _getSpecialtyDoctorsUseCase;
  final SpecialtyDoctorsRepository _repository;

  StreamSubscription<List<DoctorEntity>>? _subscription;

  int _requestId = 0;

  SpecialtyDoctorsCubit(this._getSpecialtyDoctorsUseCase, this._repository)
    : super(const SpecialtyDoctorsInitial());

  Future<void> getDoctorsBySpecialty(String specialtyId) async {
    final requestId = ++_requestId;

    emit(const SpecialtyDoctorsLoading());

    await _subscription?.cancel();

    if (isClosed || requestId != _requestId) return;

    _subscription = _repository.watchDoctors().listen(
      (doctors) {
        if (isClosed || requestId != _requestId) return;

        emit(SpecialtyDoctorsSuccess(doctors));
      },
      onError: (error) {
        if (isClosed || requestId != _requestId) return;

        if (state is! SpecialtyDoctorsSuccess) {
          emit(SpecialtyDoctorsError(error.toString()));
        }
      },
    );

    final result = await _getSpecialtyDoctorsUseCase(specialtyId);

    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) {
        if (state is! SpecialtyDoctorsSuccess) {
          emit(SpecialtyDoctorsError(failure.message));
        }
      },
      (doctors) {
        emit(SpecialtyDoctorsSuccess(doctors));
      },
    );
  }

  @override
  Future<void> close() async {
    _requestId++;

    await _subscription?.cancel();

    return super.close();
  }
}
