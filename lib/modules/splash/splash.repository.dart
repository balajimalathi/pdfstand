import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfstand/modules/splash/splash.state.dart';

import 'model/splash.model.dart';

/// Created by Balaji Malathi on 8/19/2025 at 15:22.
// features/auth/data/auth_repository.dart
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return FakeAuthRepository();
});

abstract class AuthRepository {
  Future<String> login(String email, String password);
}

class FakeAuthRepository implements AuthRepository {
  @override
  Future<String> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email == "test@test.com" && password == "password") {
      return email;
    }
    throw Exception("Invalid credentials");
  }
}
