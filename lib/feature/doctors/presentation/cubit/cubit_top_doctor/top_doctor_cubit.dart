import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/doctors/domain/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/usecase/get_top_rated_doctors_usecase.dart';

part 'top_doctor_state.dart';

class TopDoctorCubit extends Cubit<TopDoctorState> {
  final GetTopRatedDoctorsUseCase _getTopRatedDoctorsUseCase;

  TopDoctorCubit(this._getTopRatedDoctorsUseCase) : super(TopDoctorInitial());

  Future<void> getTopRatedDoctors() async {
    emit(TopDoctorLoading());

    final result = await _getTopRatedDoctorsUseCase();

    result.fold(
      (failure) => emit(TopDoctorError(failure.message)),
      (doctors) => emit(TopDoctorSuccess(doctors)),
    );
  }
}
