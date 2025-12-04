import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_view.dart';
import 'cart_viewmodel.dart';
import 'cart_service.dart';

class CartFactory {
  static Widget create(CartService cartService, VoidCallback onCheckout) {
    return Consumer<CartViewModel>(
      builder: (context, viewModel, _) {
        return CartView(onCheckout: onCheckout);
      },
    );
  }
}