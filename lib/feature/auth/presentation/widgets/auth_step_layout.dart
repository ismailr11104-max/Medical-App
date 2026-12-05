import 'package:flutter/material.dart';
import 'package:medical_app/core/widgets/custom_button.dart';

class AuthStepLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  final String buttonText;
  final bool isLoading;
  final VoidCallback onPressed;

  const AuthStepLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.buttonText,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(subtitle, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 32),
          child,
          const Spacer(),
          CustomButton(
            text: buttonText,
            isLoading: isLoading,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}
