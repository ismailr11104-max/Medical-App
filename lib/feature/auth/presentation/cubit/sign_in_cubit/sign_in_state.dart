import 'package:medical_app/core/entities/user_entity.dart';

abstract class SignInState {}

class SignInInitial extends SignInState {}

class SignInLoading extends SignInState {}

class SignInSuccess extends SignInState {
  final UserEntity user;

  SignInSuccess(this.user);
}

class SignInFailure extends SignInState {
  final String message;

  SignInFailure(this.message);
}
