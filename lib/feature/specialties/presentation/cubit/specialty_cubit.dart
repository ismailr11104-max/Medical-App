import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/specialties/domain/usecase/get_specialties_usecase.dart';
import 'package:medical_app/feature/specialties/domain/usecase/watch_specialties_use_case.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_state.dart';

class SpecialtyCubit extends Cubit<SpecialtyState> {
  final GetSpecialtiesUseCase _getSpecialtiesUseCase;
  final WatchSpecialtiesUseCase _watchSpecialtiesUseCase;

  StreamSubscription? _subscription;

  SpecialtyCubit(this._getSpecialtiesUseCase, this._watchSpecialtiesUseCase)
    : super(const SpecialtyInitial());

  Future<void> getSpecialties() async {
    emit(const SpecialtyLoading());

    _subscription ??= _watchSpecialtiesUseCase().listen((specialties) {
      if (isClosed) return;

      emit(SpecialtySuccess(specialties));
    });

    final result = await _getSpecialtiesUseCase();

    if (isClosed) return;

    result.fold((failure) {
      emit(SpecialtyError(failure.message));
    }, (_) {});
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}

