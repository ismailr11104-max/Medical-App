part of 'booking_cubit.dart';

class BookingState {
  final DateTime selectedDate;
  final String? selectedTime;
  final List<String> bookedTimes;
  final ResponseStatus status;
  final String? message;
  final AppointmentEntity? appointment;

  BookingState({
    DateTime? selectedDate,
    this.selectedTime,
    this.bookedTimes = const [],
    this.status = ResponseStatus.initial,
    this.message,
    this.appointment,
  }) : selectedDate = selectedDate ?? DateTime.now();

  BookingState copyWith({
    DateTime? selectedDate,
    String? selectedTime,
    bool clearSelectedTime = false,
    List<String>? bookedTimes,
    ResponseStatus? status,
    String? message,
    AppointmentEntity? appointment,
  }) {
    return BookingState(
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: clearSelectedTime
          ? null
          : selectedTime ?? this.selectedTime,
      bookedTimes: bookedTimes ?? this.bookedTimes,
      status: status ?? this.status,
      message: message,
      appointment: appointment ?? this.appointment,
    );
  }
}
