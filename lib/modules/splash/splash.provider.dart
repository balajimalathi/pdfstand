import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfstand/core/storage/storage_manager.dart';
import 'package:pdfstand/modules/splash/splash.repository.dart';
import 'package:pdfstand/modules/splash/splash.state.dart';
import 'package:qlevar_router/qlevar_router.dart';

/// Created by Balaji Malathi on 8/19/2025 at 15:22.

class LoginController extends Notifier<UserState> {
  late final AuthRepository _repo;

  final emailController = TextEditingController();
  final passController = TextEditingController();


  @override
  UserState build() {
    _repo = FakeAuthRepository();
    return UserState();
  }

  Future<void> login(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true);
      var response = await _repo.login(email, password);
      state = state.copyWith(email: response, isLoading: false);

      StorageManager.instance.set<bool>("loggedin", true);
      QR.to('/app');

    } catch (e) {
      print(e);
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> update(String value) async {
    state = state.copyWith(value: value, isLoading: false);
  }
}

final loginControllerProvider = NotifierProvider<LoginController, UserState>(
  () => LoginController(),
);
