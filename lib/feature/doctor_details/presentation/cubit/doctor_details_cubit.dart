import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/models/doctor_model.dart';
import 'package:medical_app/feature/doctor_details/domain/usecase/get_doctor_details.dart';

part 'doctor_details_state.dart';

class DoctorDetailsCubit extends Cubit<DoctorDetailsState> {
  final GetDoctorDetailsUseCase _getDoctorDetailsUseCase;

  DoctorDetailsCubit(this._getDoctorDetailsUseCase)
    : super(DoctorDetailsInitial());

  Future<void> getDoctorDetails(String doctorId) async {
    emit(DoctorDetailsLoading());

    final result = await _getDoctorDetailsUseCase(doctorId);

    result.fold(
      (failure) => emit(DoctorDetailsError(failure.message)),
      (doctor) => emit(DoctorDetailsSuccess(doctor)),
    );
  }
}
