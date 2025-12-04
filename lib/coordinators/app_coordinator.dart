import 'package:flutter/material.dart';
import 'coordinator.dart';
import '../scenes/login/login_factory.dart';
import '../scenes/main/main_container_factory.dart';
import '../scenes/cart/cart_service.dart';

class AppCoordinator implements Coordinator {
  final GlobalKey<NavigatorState> navigatorKey;
  final CartService cartService;

  AppCoordinator({
    required this.navigatorKey,
    required this.cartService,
  });

  @override
  void start() {
    navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(builder: (_) => LoginFactory.create(this)),
    );
  }

  void showMain() {
    navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(
        builder: (_) => MainContainerFactory.create(logout, cartService),
      ),
    );
  }

  void logout() {
    start();
  }
}