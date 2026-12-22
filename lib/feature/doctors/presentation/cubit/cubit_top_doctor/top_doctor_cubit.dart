import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/repo/top_rated_doctors_repository.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_top_rated_doctors_usecase.dart';

part 'top_doctor_state.dart';

class TopDoctorCubit extends Cubit<TopDoctorState> {
  final GetTopRatedDoctorsUseCase _getTopRatedDoctorsUseCase;
  final TopRatedDoctorsRepository _repository;

  StreamSubscription<List<DoctorEntity>>? _subscription;

  TopDoctorCubit(this._getTopRatedDoctorsUseCase, this._repository)
    : super(const TopDoctorInitial());

  Future<void> getTopRatedDoctors() async {
    if (state is TopDoctorLoading) return;

    emit(const TopDoctorLoading());

    _subscription ??= _repository.watchTopRatedDoctors().listen(
      (doctors) {
        if (!isClosed) {
          emit(TopDoctorSuccess(doctors));
        }
      },
      onError: (error) {
        if (!isClosed && state is! TopDoctorSuccess) {
          emit(TopDoctorError(error.toString()));
        }
      },
    );

    final result = await _getTopRatedDoctorsUseCase();

    if (isClosed) return;

    result.fold(
      (failure) {
        if (state is! TopDoctorSuccess) {
          emit(TopDoctorError(failure.message));
        }
      },
      (doctors) {
        emit(TopDoctorSuccess(doctors));
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
