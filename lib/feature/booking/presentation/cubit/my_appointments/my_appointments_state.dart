part of 'my_appointments_cubit.dart';

class MyAppointmentsState {
  final ResponseStatus status;
  final String? message;
  final List<AppointmentEntity> appointments;
  final AppointmentTab selectedTab;
  final String? cancellingAppointmentId;

  const MyAppointmentsState({
    this.status = ResponseStatus.initial,
    this.message,
    this.appointments = const [],
    this.selectedTab = AppointmentTab.upcoming,
    this.cancellingAppointmentId,
  });

  List<AppointmentEntity> get filteredAppointments {
    return appointments.where((appointment) {
      switch (selectedTab) {
        case AppointmentTab.upcoming:
          return appointment.status == 'pending' ||
              appointment.status == 'confirmed';

        case AppointmentTab.completed:
          return appointment.status == 'completed';

        case AppointmentTab.canceled:
          return appointment.status == 'canceled';
      }
    }).toList();
  }

  MyAppointmentsState copyWith({
    ResponseStatus? status,
    String? message,
    bool clearMessage = false,
    List<AppointmentEntity>? appointments,
    AppointmentTab? selectedTab,
    String? cancellingAppointmentId,
    bool clearCancellingAppointmentId = false,
  }) {
    return MyAppointmentsState(
      status: status ?? this.status,
      message: clearMessage ? null : message ?? this.message,
      appointments: appointments ?? this.appointments,
      selectedTab: selectedTab ?? this.selectedTab,
      cancellingAppointmentId: clearCancellingAppointmentId
          ? null
          : cancellingAppointmentId ?? this.cancellingAppointmentId,
    );
  }
}
