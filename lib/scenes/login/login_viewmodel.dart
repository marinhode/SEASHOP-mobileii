import 'package:flutter/foundation.dart';

enum LoginState { idle, loading, success, error }

class LoginViewModel extends ChangeNotifier {
  LoginState _state = LoginState.idle;
  String? _errorMessage;

  LoginState get state => _state;
  String? get errorMessage => _errorMessage;

  Future<void> login(String username, String password) async {
    _state = LoginState.loading;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    if (username == 'admin' && password == '123456') {
      _state = LoginState.success;
    } else {
      _state = LoginState.error;
      _errorMessage = 'Usuário ou senha inválidos';
    }
    notifyListeners();
  }
}