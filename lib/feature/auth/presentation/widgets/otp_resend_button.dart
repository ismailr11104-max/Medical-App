import 'dart:async';

import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';

class OtpResendButton extends StatefulWidget {
  final bool isLoading;
  final VoidCallback onResend;

  const OtpResendButton({
    super.key,
    required this.isLoading,
    required this.onResend,
  });

  @override
  State<OtpResendButton> createState() => _OtpResendButtonState();
}

class _OtpResendButtonState extends State<OtpResendButton> {
  static const _duration = 60;

  Timer? _timer;
  int _seconds = _duration;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = _duration);

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds <= 1) t.cancel();
      setState(() => _seconds--);
    });
  }

  void _handlePressed() {
    widget.onResend();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canResend = _seconds <= 0 && !widget.isLoading;

    final label = widget.isLoading
        ? 'Sending code...'
        : canResend
        ? 'Resend Code'
        : 'Resend code in $_seconds seconds';

    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: canResend
            ? AppColors.primary
            : AppColors.textSecondary,
      ),
      onPressed: canResend ? _handlePressed : null,
      child: Text(label),
    );
  }
}
