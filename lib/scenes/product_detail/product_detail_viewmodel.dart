import 'package:flutter/foundation.dart';
import '../cart/cart_service.dart';
import '../../models/product.dart';

class ProductDetailViewModel extends ChangeNotifier {
  final Product product;
  final CartService cartService;
  int _quantity = 1;

  ProductDetailViewModel({required this.product, required this.cartService});

  int get quantity => _quantity;

  // mantêm nomes esperados pelo view (incrementQuantity/decrementQuantity)
  void incrementQuantity() {
    _quantity++;
    notifyListeners();
  }

  void decrementQuantity() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }

  double get totalPrice => product.price * _quantity;

  void addToCart() {
    for (var i = 0; i < _quantity; i++) {
      cartService.addProduct(product);
    }
    // opcional: resetar quantidade ou emitir feedback
  }
}