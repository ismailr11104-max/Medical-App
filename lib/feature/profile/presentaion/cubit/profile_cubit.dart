import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/enums/response_status.dart';
import 'package:medical_app/feature/profile/domain/usecase/get_profile_usecase.dart';
import 'package:medical_app/feature/profile/domain/usecase/update_profile_usecase.dart';
import 'package:medical_app/feature/profile/domain/usecase/upload_profile_image_usecase.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase _getProfileUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;
  final UploadProfileImageUseCase _uploadProfileImageUseCase;

  ProfileCubit(
    this._getProfileUseCase,
    this._updateProfileUseCase,
    this._uploadProfileImageUseCase,
  ) : super(const ProfileState());

  // Get Profile
  Future<void> getProfile() async {
    emit(state.copyWith(status: ResponseStatus.loading, clearMessage: true));

    final result = await _getProfileUseCase();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ResponseStatus.error,
            message: failure.message,
          ),
        );
      },
      (user) {
        emit(state.copyWith(user: user, status: ResponseStatus.success));
      },
    );
  }

  // Update Profile
  Future<void> updateProfile({required UserEntity user}) async {
    emit(
      state.copyWith(updateStatus: ResponseStatus.loading, clearMessage: true),
    );

    final result = await _updateProfileUseCase(user: user);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            updateStatus: ResponseStatus.error,
            message: failure.message,
          ),
        );
      },
      (updatedUser) {
        emit(
          state.copyWith(
            user: updatedUser,
            updateStatus: ResponseStatus.success,
          ),
        );
      },
    );
  }

  // Upload Profile Image
  Future<void> uploadProfileImage({required XFile image}) async {
    emit(
      state.copyWith(imageStatus: ResponseStatus.loading, clearMessage: true),
    );

    final result = await _uploadProfileImageUseCase(image: image);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            imageStatus: ResponseStatus.error,
            message: failure.message,
          ),
        );
      },
      (updatedUser) {
        emit(
          state.copyWith(
            user: updatedUser,
            imageStatus: ResponseStatus.success,
          ),
        );
      },
    );
  }
}
