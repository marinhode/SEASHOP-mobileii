import 'package:flutter/foundation.dart';
import 'cart_service.dart';
import 'cart_viewmodel.dart';

class CartProvider extends ChangeNotifier {
  static final CartProvider _instance = CartProvider._internal();
  
  factory CartProvider() {
    return _instance;
  }
  
  CartProvider._internal() {
    _cartService = CartService();
    _cartViewModel = CartViewModel(service: _cartService);
  }

  late final CartService _cartService;
  late final CartViewModel _cartViewModel;

  CartService get cartService => _cartService;
  CartViewModel get cartViewModel => _cartViewModel;
}