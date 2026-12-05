import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_validators.dart';
import 'package:medical_app/feature/auth/presentation/widgets/auth_step_layout.dart';
import 'package:medical_app/feature/auth/presentation/widgets/otp_input_field.dart';
import 'package:medical_app/feature/auth/presentation/widgets/otp_resend_button.dart';

class VerifyOtpStep extends StatefulWidget {
  final String email;
  final bool isLoading;
  final bool isResending;
  final ValueChanged<String> onVerify;
  final VoidCallback onResend;

  const VerifyOtpStep({
    super.key,
    required this.email,
    required this.isLoading,
    required this.isResending,
    required this.onVerify,
    required this.onResend,
    required int resendVersion,
  });

  @override
  State<VerifyOtpStep> createState() => _VerifyOtpStepState();
}

class _VerifyOtpStepState extends State<VerifyOtpStep> {
  final _otpController = TextEditingController();

  bool get _busy => widget.isLoading || widget.isResending;

  void _verify() {
    if (_busy) return;

    final otp = _otpController.text.trim();
    if (AppValidators.validateOtp(otp) != null) return;

    widget.onVerify(otp);
  }

  void _resend() {
    _otpController.clear();
    widget.onResend();
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthStepLayout(
      title: 'Verify Your Email',
      subtitle: 'Enter the 6-digit code sent to ${widget.email}',
      buttonText: 'Verify Code',
      isLoading: widget.isLoading,
      onPressed: _verify,
      child: Column(
        children: [
          OtpInputField(
            controller: _otpController,
            enabled: !_busy,
            onCompleted: (_) => _verify(),
          ),
          const SizedBox(height: 24),
          OtpResendButton(isLoading: _busy, onResend: _resend),
        ],
      ),
    );
  }
}
