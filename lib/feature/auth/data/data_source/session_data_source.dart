import 'package:medical_app/core/models/user_model.dart';

abstract class SessionDataSource {
  UserModel? getCurrentUser();

  String? getCurrentUserId();

  Future<void> signOut();
}
