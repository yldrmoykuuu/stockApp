import 'package:flutter/material.dart';
import 'package:stokapp/models/userModel.dart';
import 'package:stokapp/services/loginService.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginService _loginService = LoginService();

  Usermodel? user;
  bool isLoading = false;
  String? errorMessage;

  Future<void> login(String UserName, String Password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      user = await _loginService.fetchUser(UserName, Password);
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
