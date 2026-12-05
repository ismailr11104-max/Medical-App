import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medical_app/core/utils/app_images.dart';
import 'package:medical_app/core/utils/app_validators.dart';
import 'package:medical_app/core/widgets/custom_button.dart';
import 'package:medical_app/core/widgets/custom_text_field.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:medical_app/feature/auth/presentation/widgets/auth_switch_row.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key, this.isLoading = false});

  final bool isLoading;

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      context.read<SignUpCubit>().signUp(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 16),
            CustomTextField(
              controller: _nameController,
              hintText: 'Enter your name',
              prefixIcon: SvgPicture.asset(AppImages.user),
              validator: AppValidators.validateName,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _emailController,
              hintText: 'Enter your email',
              prefixIcon: SvgPicture.asset(AppImages.email),
              keyboardType: TextInputType.emailAddress,
              validator: AppValidators.validateEmail,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _passwordController,
              hintText: 'Enter your password',
              prefixIcon: SvgPicture.asset(AppImages.password),
              isPassword: true,
              validator: AppValidators.validatePassword,
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Sign Up',
              isLoading: widget.isLoading,
              onPressed: _onSignUpPressed,
            ),
            const SizedBox(height: 24),
            AuthSwitchRow(
              text: 'Already have an account? ',
              actionText: 'Sign In',
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
