part of 'profile_cubit.dart';

class ProfileState {
  final UserEntity? user;
  final ResponseStatus status;
  final ResponseStatus updateStatus;
  final ResponseStatus imageStatus;
  final String? message;

  const ProfileState({
    this.user,
    this.status = ResponseStatus.initial,
    this.updateStatus = ResponseStatus.initial,
    this.imageStatus = ResponseStatus.initial,
    this.message,
  });

  ProfileState copyWith({
    UserEntity? user,
    ResponseStatus? status,
    ResponseStatus? updateStatus,
    ResponseStatus? imageStatus,
    String? message,
    bool clearMessage = false,
  }) {
    return ProfileState(
      user: user ?? this.user,
      status: status ?? this.status,
      updateStatus: updateStatus ?? this.updateStatus,
      imageStatus: imageStatus ?? this.imageStatus,
      message: clearMessage ? null : message ?? this.message,
    );
  }
}
