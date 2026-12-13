import 'package:medical_app/core/models/user_model.dart';
import 'package:medical_app/core/services/network/auth_client.dart';

import 'session_data_source.dart';

class SessionDataSourceImpl implements SessionDataSource {
  final AuthClient authClient;

  SessionDataSourceImpl(this.authClient);

  @override
  UserModel? getCurrentUser() {
    final user = authClient.getCurrentUser();

    if (user == null) return null;

    return UserModel.fromSupaBaseUser(user);
  }

  @override
  String? getCurrentUserId() {
    return authClient.getCurrentUserId();
  }

  @override
  Future<void> signOut() async {
    await authClient.signOut();
  }
}
