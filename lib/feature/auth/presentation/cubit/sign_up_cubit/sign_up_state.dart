import 'package:medical_app/core/entities/user_entity.dart';

abstract class SignUpState {}

class SignUpInitial extends SignUpState {}

class SignUpLoading extends SignUpState {}

class SignUpSuccess extends SignUpState {
  final UserEntity user;

  SignUpSuccess(this.user);
}

class SignUpFailure extends SignUpState {
  final String message;

  SignUpFailure(this.message);
}
