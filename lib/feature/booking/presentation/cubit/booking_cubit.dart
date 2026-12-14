import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/enums/response_status.dart';
import 'package:medical_app/feature/auth/domain/use_cases/session_usecases.dart';

import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/domain/usecase/create_appointment_usecase.dart';
import 'package:medical_app/feature/booking/domain/usecase/get_booked_times_usecase.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final CreateAppointmentUseCase _createAppointmentUseCase;
  final GetCurrentUserIdUseCase _getCurrentUserIdUseCase;
  final GetBookedTimesUseCase _getBookedTimesUseCase;

  BookingCubit(
    this._createAppointmentUseCase,
    this._getCurrentUserIdUseCase,
    this._getBookedTimesUseCase,
  ) : super(BookingState());

  // Select appointment date and load booked times
  Future<void> selectDate({
    required DateTime date,
    required String doctorId,
  }) async {
    emit(
      state.copyWith(
        selectedDate: date,
        clearSelectedTime: true,
        bookedTimes: [],
        status: ResponseStatus.initial,
        message: null,
      ),
    );

    await getBookedTimes(doctorId: doctorId, appointmentDate: date);
  }

  // Select appointment time
  void selectTime(String time) {
    if (state.bookedTimes.contains(time)) return;

    emit(
      state.copyWith(
        selectedTime: time,
        status: ResponseStatus.initial,
        message: null,
      ),
    );
  }

  // Get booked appointment times
  Future<void> getBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
  }) async {
    final result = await _getBookedTimesUseCase(
      doctorId: doctorId,
      appointmentDate: appointmentDate,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ResponseStatus.error,
            message: failure.message,
          ),
        );
      },
      (bookedTimes) {
        emit(
          state.copyWith(
            bookedTimes: bookedTimes,
            status: ResponseStatus.initial,
            message: null,
          ),
        );
      },
    );
  }

  // Create appointment
  Future<void> createAppointment({required String doctorId}) async {
    if (state.status == ResponseStatus.loading) return;

    if (state.selectedTime == null) {
      emit(
        state.copyWith(
          status: ResponseStatus.error,
          message: 'Please select an appointment time.',
        ),
      );
      return;
    }

    if (state.bookedTimes.contains(state.selectedTime)) {
      emit(
        state.copyWith(
          status: ResponseStatus.error,
          message: 'This appointment time is already booked.',
        ),
      );
      return;
    }

    final userResult = _getCurrentUserIdUseCase();

    if (userResult.isLeft()) {
      userResult.fold(
        (failure) => emit(
          state.copyWith(
            status: ResponseStatus.error,
            message: failure.message,
          ),
        ),
        (_) {},
      );
      return;
    }

    final patientId = userResult.getOrElse(() => null);

    if (patientId == null) {
      emit(
        state.copyWith(
          status: ResponseStatus.error,
          message: 'Please sign in before booking an appointment.',
        ),
      );
      return;
    }

    final selectedDate = state.selectedDate;
    final selectedTime = state.selectedTime!;

    emit(state.copyWith(status: ResponseStatus.loading, message: null));

    final result = await _createAppointmentUseCase(
      doctorId: doctorId,
      patientId: patientId,
      appointmentDate: selectedDate,
      appointmentTime: selectedTime,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ResponseStatus.error,
            message: failure.message,
          ),
        );
      },
      (appointment) {
        emit(
          state.copyWith(
            status: ResponseStatus.success,
            appointment: appointment,
            bookedTimes: [...state.bookedTimes, selectedTime],
            message: 'Appointment booked successfully.',
          ),
        );
      },
    );
  }
}
