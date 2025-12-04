import 'package:flutter/material.dart';
import 'main_container_view.dart';
import '../cart/cart_service.dart';

class MainContainerFactory {
  static Widget create(VoidCallback onLogout, CartService cartService) {
    return MainContainerView(
      onLogout: onLogout,
      cartService: cartService,
    );
  }
}