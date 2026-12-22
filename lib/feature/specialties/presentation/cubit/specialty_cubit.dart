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

    _subscription ??= _watchSpecialtiesUseCase().listen(
      (specialties) {
        if (isClosed) return;

        emit(SpecialtySuccess(specialties));
      },
      onError: (error) {
        if (isClosed) return;

        if (state is! SpecialtySuccess) {
          emit(SpecialtyError(error.toString()));
        }
      },
    );

    final result = await _getSpecialtiesUseCase();

    if (isClosed) return;

    result.fold(
      (failure) {
        if (state is! SpecialtySuccess) {
          emit(SpecialtyError(failure.message));
        }
      },
      (specialties) {
        emit(SpecialtySuccess(specialties));
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
