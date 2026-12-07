import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/error/failures.dart';

abstract class SocialAuthState {}

class SocialAuthInitial extends SocialAuthState {}

class SocialAuthLoading extends SocialAuthState {}

class SocialAuthSuccess extends SocialAuthState {
  final UserEntity user;

  SocialAuthSuccess(this.user);
}

class SocialAuthFacebookLaunched extends SocialAuthState {}

class SocialAuthFailure extends SocialAuthState {
  final Failure failure;

  SocialAuthFailure(this.failure);
}
