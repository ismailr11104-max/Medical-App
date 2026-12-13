part of 'booking_cubit.dart';

abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingSuccess extends BookingState {
  final AppointmentEntity appointment;

  BookingSuccess(this.appointment);
}

class BookingError extends BookingState {
  final String message;

  BookingError(this.message);
}
