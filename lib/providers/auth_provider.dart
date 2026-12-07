import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/auth_model.dart';
import 'package:flutter_application_3/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  Auth? data;

  Future<bool> signUpProvider({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final temp = await AuthService.signUp(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    data = temp;

    return temp.status;
  }

  Future<bool> loginProvider({
    required String email,
    required String password,
  }) async {
    final temp = await AuthService.login(email: email, password: password);
    data = temp;

    return temp.status;
  }
}
