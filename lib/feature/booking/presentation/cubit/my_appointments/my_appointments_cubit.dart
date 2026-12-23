import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/enums/appointments_tap.dart';
import 'package:medical_app/core/enums/response_status.dart';
import 'package:medical_app/feature/auth/domain/use_cases/session_usecases.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';
import 'package:medical_app/feature/booking/domain/usecase/cancel_appointment_usecase.dart';
import 'package:medical_app/feature/booking/domain/usecase/get_my_appointments_usecase.dart';

part 'my_appointments_state.dart';

class MyAppointmentsCubit extends Cubit<MyAppointmentsState> {
  final GetCurrentUserIdUseCase _getCurrentUserIdUseCase;
  final GetMyAppointmentsUseCase _getMyAppointmentsUseCase;
  final CancelAppointmentUseCase _cancelAppointmentUseCase;

  MyAppointmentsCubit(
    this._getCurrentUserIdUseCase,
    this._getMyAppointmentsUseCase,
    this._cancelAppointmentUseCase,
  ) : super(const MyAppointmentsState());

  void changeTab(AppointmentTab tab) {
    emit(state.copyWith(selectedTab: tab));
  }

  Future<void> getMyAppointments() async {
    if (state.status == ResponseStatus.loading) return;

    emit(state.copyWith(status: ResponseStatus.loading, clearMessage: true));

    final userResult = _getCurrentUserIdUseCase();

    final patientId = userResult.fold<String?>((failure) => null, (id) => id);

    if (patientId == null) {
      emit(
        state.copyWith(
          status: ResponseStatus.error,
          message: 'Please sign in first.',
        ),
      );
      return;
    }

    final result = await _getMyAppointmentsUseCase(patientId: patientId);

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ResponseStatus.error,
            message: failure.message,
          ),
        );
      },
      (appointments) {
        final sortedAppointments = [...appointments]
          ..sort((a, b) {
            final dateCompare = a.appointmentDate.compareTo(b.appointmentDate);

            if (dateCompare != 0) return dateCompare;

            return a.appointmentTime.compareTo(b.appointmentTime);
          });

        emit(
          state.copyWith(
            status: ResponseStatus.success,
            appointments: sortedAppointments,
            clearMessage: true,
          ),
        );
      },
    );
  }

  Future<void> cancelAppointment(String appointmentId) async {
    if (state.cancellingAppointmentId != null) return;

    final index = state.appointments.indexWhere(
      (appointment) => appointment.id == appointmentId,
    );

    if (index == -1) return;

    final appointment = state.appointments[index];

    if (appointment.status != 'pending') return;

    emit(
      state.copyWith(
        cancellingAppointmentId: appointmentId,
        clearMessage: true,
      ),
    );

    final result = await _cancelAppointmentUseCase(
      appointmentId: appointmentId,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            message: failure.message,
            clearCancellingAppointmentId: true,
          ),
        );
      },
      (updatedAppointment) {
        final updatedAppointments = [...state.appointments];

        updatedAppointments[index] = appointment.copyWith(
          status: updatedAppointment.status,
          updatedAt: updatedAppointment.updatedAt,
        );

        emit(
          state.copyWith(
            status: ResponseStatus.success,
            appointments: updatedAppointments,
            clearCancellingAppointmentId: true,
            message: 'Appointment canceled successfully.',
          ),
        );
        getMyAppointments();
      },
    );
  }
}
