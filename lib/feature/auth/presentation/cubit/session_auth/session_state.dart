part of 'session_cubit.dart';

abstract class SessionState {}

class SessionInitial extends SessionState {}

class SessionLoading extends SessionState {}

class SessionUserLoaded extends SessionState {
  final UserEntity? user;

  SessionUserLoaded(this.user);
}

class SessionUserIdLoaded extends SessionState {
  final String? userId;

  SessionUserIdLoaded(this.userId);
}

class SessionSignedOut extends SessionState {}

class SessionError extends SessionState {
  final String message;

  SessionError(this.message);
}
