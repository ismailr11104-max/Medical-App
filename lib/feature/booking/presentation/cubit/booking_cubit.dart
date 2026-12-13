import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/domain/usecase/create_appointment_usecase.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final CreateAppointmentUseCase _createAppointmentUseCase;

  BookingCubit(this._createAppointmentUseCase) : super(BookingInitial());

  Future<void> createAppointment({
    required String doctorId,
    required String patientId,
    required DateTime appointmentDate,
    required String appointmentTime,
  }) async {
    emit(BookingLoading());

    final result = await _createAppointmentUseCase(
      doctorId: doctorId,
      patientId: patientId,
      appointmentDate: appointmentDate,
      appointmentTime: appointmentTime,
    );

    result.fold(
      (failure) => emit(BookingError(failure.message)),
      (appointment) => emit(BookingSuccess(appointment)),
    );
  }
}
