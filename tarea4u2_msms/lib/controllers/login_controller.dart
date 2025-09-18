import 'package:flutter/material.dart';
import '../services/login_service.dart';
import '../models/user_model.dart';
import '../views/home_page.dart';

class LoginController with ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<User?> login(
    String username,
    String password,
    BuildContext context,
  ) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final user = await LoginService.login(username, password);

      _isLoading = false;
      notifyListeners();

      if (user != null) {
        // Navegar a la pantalla principal
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
        return user;
      } else {
        _errorMessage = 'Credenciales incorrectas';
        notifyListeners();
        return null;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}
