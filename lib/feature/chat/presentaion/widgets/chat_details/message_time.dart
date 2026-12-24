import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class MessageTime extends StatelessWidget {
  final DateTime dateTime;
  final bool isPatient;

  const MessageTime({
    super.key,
    required this.dateTime,
    required this.isPatient,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      DateFormat('hh:mm a').format(dateTime.toLocal()),
      style: AppTextStyles.regular10.copyWith(color: AppColors.textSecondary),
    );
  }
}
