import 'package:flutter/material.dart';
import 'package:medical_app/core/entities/user_entity.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/profile/presentaion/widgets/edit_profile_body.dart';

class EditProfileView extends StatelessWidget {
  final UserEntity user;

  const EditProfileView({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Edit Profile'),
      body: EditProfileBody(user: user),
    );
  }
}
