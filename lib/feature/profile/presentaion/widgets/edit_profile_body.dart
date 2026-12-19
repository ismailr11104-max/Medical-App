import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/enums/gender.dart';
import 'package:medical_app/core/enums/response_status.dart';
import 'package:medical_app/core/utils/app_date_picker.dart';
import 'package:medical_app/core/utils/app_snackbar.dart';
import 'package:medical_app/core/utils/date_formatter.dart';
import 'package:medical_app/feature/profile/presentaion/cubit/profile_cubit.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/edit_profile_form.dart';

class EditProfileBody extends StatefulWidget {
  final UserEntity user;

  const EditProfileBody({super.key, required this.user});

  @override
  State<EditProfileBody> createState() => _EditProfileBodyState();
}

class _EditProfileBodyState extends State<EditProfileBody> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dateController;

  DateTime? _dateOfBirth;
  Gender? _gender;
  String? _bloodType;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.user.displayName ?? '',
    );

    _phoneController = TextEditingController(
      text: widget.user.phoneNumber ?? '',
    );

    _dateOfBirth = widget.user.dateOfBirth;
    _gender = Gender.fromString(widget.user.gender);
    _bloodType = widget.user.bloodType;

    _dateController = TextEditingController(
      text: DateFormatter.toDisplayDate(_dateOfBirth),
    );
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final updatedUser = UserEntity(
      id: widget.user.id,
      email: widget.user.email,
      displayName: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim().isEmpty
          ? null
          : _phoneController.text.trim(),
      dateOfBirth: _dateOfBirth,
      gender: _gender?.name,
      bloodType: _bloodType,
      photoUrl: widget.user.photoUrl,
      isEmailVerified: widget.user.isEmailVerified,
      createdAt: widget.user.createdAt,
    );

    await context.read<ProfileCubit>().updateProfile(user: updatedUser);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _dateController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          previous.updateStatus != current.updateStatus,
      listener: (context, state) {
        if (state.updateStatus == ResponseStatus.success) {
          AppSnackBar.showSuccess(context, 'Profile updated successfully');

          Navigator.pop(context);
        } else if (state.updateStatus == ResponseStatus.error) {
          AppSnackBar.showError(
            context,
            state.message ?? 'Failed to update profile',
          );
        }
      },
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: EditProfileForm(
              formKey: _formKey,
              nameController: _nameController,
              phoneController: _phoneController,
              dateController: _dateController,
              gender: _gender,
              bloodType: _bloodType,
              onGenderChanged: (value) {
                setState(() {
                  _gender = value;
                });
              },
              onBloodTypeChanged: (value) {
                setState(() {
                  _bloodType = value;
                });
              },
              onDateTap: () async {
                final selectedDate = await AppDatePicker.show(
                  context: context,
                  initialDate: _dateOfBirth,
                );

                if (!mounted || selectedDate == null) return;

                setState(() {
                  _dateOfBirth = selectedDate;
                  _dateController.text = DateFormatter.toDisplayDate(
                    selectedDate,
                  );
                });
              },
              onSubmit: _updateProfile,
              isLoading: state.updateStatus == ResponseStatus.loading,
            ),
          );
        },
      ),
    );
  }
}
