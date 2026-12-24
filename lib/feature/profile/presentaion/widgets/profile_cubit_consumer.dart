import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medical_app/core/enums/response_status.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_snackbar.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/feature/auth/presentation/cubit/session_auth/session_cubit.dart';
import 'package:medical_app/feature/auth/presentation/screens/sign_in_view.dart';
import 'package:medical_app/feature/profile/presentaion/cubit/profile_cubit.dart';
import 'package:medical_app/feature/profile/presentaion/screens/edit_profile_view.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/health_stats_row.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/logout_confirmation_dialog.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/profile_header_widget.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/profile_menu_card.dart';

class ProfileBlocConsumer extends StatelessWidget {
  const ProfileBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SessionCubit, SessionState>(
      listener: (context, sessionState) {
        if (sessionState is SessionSignedOut) {
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(SignInView.signInRouts, (route) => false);
        } else if (sessionState is SessionError) {
          AppSnackBar.showError(context, sessionState.message);
        }
      },
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state.imageStatus == ResponseStatus.error &&
              state.message != null) {
            AppSnackBar.showError(context, state.message!);
          } else if (state.imageStatus == ResponseStatus.success) {
            AppSnackBar.showSuccess(
              context,
              'Profile image updated successfully',
            );
          }

          if (state.updateStatus == ResponseStatus.error &&
              state.message != null) {
            AppSnackBar.showError(context, state.message!);
          } else if (state.updateStatus == ResponseStatus.success) {
            AppSnackBar.showSuccess(context, 'Profile updated successfully');
          }
        },
        builder: (context, state) {
          if (state.status == ResponseStatus.loading && state.user == null) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.background),
            );
          }

          if (state.status == ResponseStatus.error && state.user == null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    state.message ?? 'Something went wrong',
                    style: AppTextStyles.regular14.copyWith(
                      color: AppColors.background,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<ProfileCubit>().getProfile(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final user = state.user;

          return Column(
            children: [
              ProfileHeaderWidget(
                name:
                    user?.displayName ?? user?.email.split('@').first ?? 'User',
                imageUrl: user?.photoUrl ?? '',
                isUploadingImage: state.imageStatus == ResponseStatus.loading,
                onEditImage: () => _pickAndUploadImage(context),
                onMoreTap: () {},
              ),
              const SizedBox(height: 24),
              HealthStatsRow(
                bloodType: user?.bloodType ?? 'N/A',
                gender: user?.gender ?? 'N/A',
                age: user?.dateOfBirth != null
                    ? '${user!.dateOfBirth!.day}/${user.dateOfBirth!.month}/${user.dateOfBirth!.year}'
                    : 'N/A',
              ),
              const SizedBox(height: 28),
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: ProfileMenuCard(
                        onMySavedTap: () {},
                        onPaymentTap: () {},
                        onFaqsTap: () {},
                        onLogoutTap: () => _showLogoutDialog(context),
                        editPatient: () {
                          if (user == null) return;
                          final profileCubit = context.read<ProfileCubit>();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: profileCubit,
                                child: EditProfileView(user: user),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _pickAndUploadImage(BuildContext context) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null && context.mounted) {
      context.read<ProfileCubit>().uploadProfileImage(image: pickedFile);
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => LogoutConfirmationDialog(
        onConfirmLogout: () {
          context.read<SessionCubit>().signOut();
        },
      ),
    );
  }
}
