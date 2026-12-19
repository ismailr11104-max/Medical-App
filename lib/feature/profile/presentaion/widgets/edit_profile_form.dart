import 'package:flutter/material.dart';
import 'package:medical_app/core/enums/gender.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_validators.dart';
import 'package:medical_app/core/widgets/custom_button.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/blood_type_dropdown.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/date_of_birth_field.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/gender_selector.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/profile_text_field.dart';

class EditProfileForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController dateController;
  final Gender? gender;
  final String? bloodType;
  final ValueChanged<Gender> onGenderChanged;
  final ValueChanged<String?> onBloodTypeChanged;
  final VoidCallback onDateTap;
  final VoidCallback onSubmit;
  final bool isLoading;

  const EditProfileForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.phoneController,
    required this.dateController,
    required this.gender,
    required this.bloodType,
    required this.onGenderChanged,
    required this.onBloodTypeChanged,
    required this.onDateTap,
    required this.onSubmit,
    required this.isLoading,
  });

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileTextField(
            label: 'Full Name',
            hintText: 'Enter your full name',
            controller: nameController,
            prefixIcon: const Icon(
              Icons.person_outline,
              color: AppColors.textSecondary,
            ),
            validator: AppValidators.validateName,
          ),

          const SizedBox(height: 22),

          ProfileTextField(
            label: 'Phone Number',
            hintText: 'Enter your phone number',
            controller: phoneController,
            keyboardType: TextInputType.phone,
            prefixIcon: const Icon(
              Icons.phone_outlined,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 22),

          DateOfBirthField(controller: dateController, onTap: onDateTap),

          const SizedBox(height: 22),

          _buildLabel('Gender'),

          GenderSelector(value: gender, onChanged: onGenderChanged),

          const SizedBox(height: 22),

          _buildLabel('Blood Type'),

          BloodTypeDropdown(value: bloodType, onChanged: onBloodTypeChanged),

          const SizedBox(height: 32),

          CustomButton(
            text: 'Save Changes',
            onPressed: onSubmit,
            isLoading: isLoading,
            backgroundColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
