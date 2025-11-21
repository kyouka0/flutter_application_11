import 'package:flutter/foundation.dart';
import 'package:flutter_application_11/models/autn_model.dart';
import 'package:flutter_application_11/service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuttModel? acc;

  Future<void> Login({required String email, required String password}) async {
    acc = await AuthService.Login(email: email, password: password);
    notifyListeners();
  }

  Future<void> SignUp({
    required String email,
    required String password,
    required String contact,
    required String name,
  }) async {
    acc = await AuthService.SiginUp(
      email: email,
      password: password,
      name: name,
      contact: contact,
    );
    notifyListeners();
  }
}
