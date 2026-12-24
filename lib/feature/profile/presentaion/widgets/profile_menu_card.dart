import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';

class ProfileMenuCard extends StatelessWidget {
  const ProfileMenuCard({
    super.key,
    required this.onMySavedTap,
    required this.editPatient,
    required this.onPaymentTap,
    required this.onFaqsTap,
    required this.onLogoutTap,
  });

  final VoidCallback onMySavedTap;
  final VoidCallback editPatient;
  final VoidCallback onPaymentTap;
  final VoidCallback onFaqsTap;
  final VoidCallback onLogoutTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            _ProfileMenuTile(
              icon: Icons.person_outline,
              title: 'Edit Patient',
              onTap: editPatient,
            ),
            const Divider(color: AppColors.border, height: 20),
            _ProfileMenuTile(
              icon: Icons.favorite_border,
              title: 'My Saved',
              onTap: onMySavedTap,
            ),
            const Divider(color: AppColors.border, height: 20),
            _ProfileMenuTile(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Payment Method',
              onTap: onPaymentTap,
            ),
            const Divider(color: AppColors.border, height: 20),
            _ProfileMenuTile(
              icon: Icons.chat_bubble_outline,
              title: 'FAQs',
              onTap: onFaqsTap,
            ),
            const Divider(color: AppColors.border, height: 20),
            _ProfileMenuTile(
              icon: Icons.error_outline,
              title: 'Logout',
              isDestructive: true,
              onTap: onLogoutTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final iconColor = isDestructive ? AppColors.error : AppColors.primary;
    final textColor = isDestructive ? AppColors.error : AppColors.textPrimary;

    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      leading: CircleAvatar(
        radius: 21,
        backgroundColor: AppColors.background,
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: AppTextStyles.semiBold16.copyWith(color: textColor),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: AppColors.textSecondary,
      ),
    );
  }
}
