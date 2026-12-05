import 'package:equatable/equatable.dart';
import 'package:medical_app/core/entities/user_entity.dart';

enum ResetStep { email, otp, newPassword }

abstract class PasswordResetState extends Equatable {
  const PasswordResetState();

  @override
  List<Object?> get props => [];
}

class PasswordResetInitial extends PasswordResetState {}

class PasswordResetStepChanged extends PasswordResetState {
  final ResetStep step;

  const PasswordResetStepChanged(this.step);

  @override
  List<Object?> get props => [step];
}

class SendResetOtpLoading extends PasswordResetState {
  final bool isResend;

  const SendResetOtpLoading({this.isResend = false});

  @override
  List<Object?> get props => [isResend];
}

class SendResetOtpSuccess extends PasswordResetState {
  final bool isResend;

  const SendResetOtpSuccess({this.isResend = false});

  @override
  List<Object?> get props => [isResend];
}

class VerifyResetOtpLoading extends PasswordResetState {}

class VerifyResetOtpSuccess extends PasswordResetState {
  final UserEntity user;

  const VerifyResetOtpSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class UpdatePasswordLoading extends PasswordResetState {}

class UpdatePasswordSuccess extends PasswordResetState {}

class PasswordResetFailure extends PasswordResetState {
  final String message;

  const PasswordResetFailure(this.message);

  @override
  List<Object?> get props => [message];
}
