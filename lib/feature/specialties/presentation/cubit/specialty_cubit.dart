import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/specialties/domain/usecase/get_specialties_usecase.dart';
import 'package:medical_app/feature/specialties/presentation/cubit/specialty_state.dart';

class SpecialtyCubit extends Cubit<SpecialtyState> {
  final GetSpecialtiesUseCase _getSpecialtiesUseCase;

  SpecialtyCubit(this._getSpecialtiesUseCase) : super(const SpecialtyInitial());

  Future<void> getSpecialties() async {
    emit(const SpecialtyLoading());

    final result = await _getSpecialtiesUseCase();

    result.fold(
      (failure) {
        emit(SpecialtyError(failure.message));
      },
      (specialties) {
        emit(SpecialtySuccess(specialties));
      },
    );
  }
}
