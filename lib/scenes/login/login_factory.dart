import 'package:flutter/material.dart';
import 'login_view.dart';
import '../../coordinators/app_coordinator.dart';

class LoginFactory {
  static Widget create(AppCoordinator coordinator) {
    return LoginView(
      onLoginSuccess: () => coordinator.showMain(),
    );
  }
}