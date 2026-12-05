import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medical_app/core/utils/app_images.dart';
import 'package:medical_app/core/utils/app_validators.dart';
import 'package:medical_app/core/widgets/custom_text_field.dart';
import 'package:medical_app/feature/auth/presentation/widgets/auth_step_layout.dart';

class ForgotPasswordStep extends StatefulWidget {
  final String initialEmail;
  final bool isLoading;
  final ValueChanged<String> onSubmit;

  const ForgotPasswordStep({
    super.key,
    required this.initialEmail,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<ForgotPasswordStep> createState() => _ForgotPasswordStepState();
}

class _ForgotPasswordStepState extends State<ForgotPasswordStep> {
  final _formKey = GlobalKey<FormState>();
  late final _emailController = TextEditingController(
    text: widget.initialEmail,
  );

  void _submit() {
    if (widget.isLoading) return;
    if (_formKey.currentState!.validate()) {
      widget.onSubmit(_emailController.text.trim());
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthStepLayout(
      title: 'Forgot Password?',
      subtitle:
          'Enter your email address and we will send you a verification code.',
      buttonText: 'Reset Password',
      isLoading: widget.isLoading,
      onPressed: _submit,
      child: Form(
        key: _formKey,
        child: CustomTextField(
          controller: _emailController,
          hintText: 'Email Address',
          validator: AppValidators.validateEmail,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: SvgPicture.asset(AppImages.password),
        ),
      ),
    );
  }
}
