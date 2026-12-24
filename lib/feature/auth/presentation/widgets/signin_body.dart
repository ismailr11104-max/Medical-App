import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_images.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/utils/app_validators.dart';
import 'package:medical_app/core/widgets/custom_button.dart';
import 'package:medical_app/core/widgets/custom_text_field.dart';
import 'package:medical_app/feature/auth/presentation/cubit/sign_in_cubit/sign_in_cubit.dart';
import 'package:medical_app/feature/auth/presentation/cubit/social_cubit/social_auth_cubit.dart';
import 'package:medical_app/feature/auth/presentation/screens/reset_password_view.dart';
import 'package:medical_app/feature/auth/presentation/screens/sign_up_view.dart';
import 'package:medical_app/feature/auth/presentation/widgets/auth_switch_row.dart';

import 'or_divider.dart';
import 'social_login_button.dart';

class SignInBody extends StatefulWidget {
  final bool isLoading;

  const SignInBody({super.key, this.isLoading = false});

  @override
  State<SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends State<SignInBody> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      context.read<SignInCubit>().signIn(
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
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context)
                      .pushNamed(ResetPasswordView.resetPasswordRoute);
                },
                child: Text(
                  'Forgot Password?',
                  style: AppTextStyles.medium13.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Sign In',
              isLoading: widget.isLoading,
              onPressed: _onLoginPressed,
            ),
            const SizedBox(height: 24),
            AuthSwitchRow(
              text: "Don't have an account? ",
              actionText: 'Sign Up',
              onTap: () {
                Navigator.of(context).pushNamed(SignUpView.signUpRouts);
              },
            ),
            const SizedBox(height: 24),
            const OrDivider(),
            const SizedBox(height: 24),
            SocialLoginButton(
              text: 'Sign in with Google',
              widget: SvgPicture.asset(AppImages.google),
              onPressed: () {
                context.read<SocialAuthCubit>().signInWithGoogle();
              },
            ),
            const SizedBox(height: 16),
            SocialLoginButton(
              text: 'Sign in with Facebook',
              widget: SvgPicture.asset(AppImages.facebook),
              onPressed: () {
                context.read<SocialAuthCubit>().signInWithFacebook();
              },
            ),
          ],
        ),
      ),
    );
  }
}
