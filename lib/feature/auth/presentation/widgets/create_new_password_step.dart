import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medical_app/core/utils/app_images.dart';
import 'package:medical_app/core/utils/app_validators.dart';
import 'package:medical_app/core/widgets/custom_text_field.dart';
import 'package:medical_app/feature/auth/presentation/widgets/auth_step_layout.dart';

class CreateNewPasswordStep extends StatefulWidget {
  final bool isLoading;
  final ValueChanged<String> onSubmit;

  const CreateNewPasswordStep({
    super.key,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<CreateNewPasswordStep> createState() => _CreateNewPasswordStepState();
}

class _CreateNewPasswordStepState extends State<CreateNewPasswordStep> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  void _submit() {
    if (widget.isLoading) return;
    if (_formKey.currentState!.validate()) {
      widget.onSubmit(_passwordController.text);
    }
  }

  String? _validateConfirm(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password.';
    if (value != _passwordController.text) return 'Passwords do not match.';
    return null;
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthStepLayout(
      title: 'Create New Password',
      subtitle:
          'Your new password must be different from previously used passwords.',
      buttonText: 'Update Password',
      isLoading: widget.isLoading,
      onPressed: _submit,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomTextField(
              controller: _passwordController,
              hintText: 'New Password',
              prefixIcon: SvgPicture.asset(AppImages.password),
              isPassword: true,
              validator: AppValidators.validatePassword,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: _confirmController,
              hintText: 'Confirm Password',
              prefixIcon: SvgPicture.asset(AppImages.password),
              isPassword: true,
              validator: _validateConfirm,
            ),
          ],
        ),
      ),
    );
  }
}
