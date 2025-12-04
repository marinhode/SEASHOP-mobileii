import 'package:flutter/foundation.dart';
import 'cart_service.dart';
import '../../models/cart_item.dart';

class CartViewModel extends ChangeNotifier {
  final CartService service;

  CartViewModel({required this.service}) {
    service.addListener(_onServiceChanged);
  }

  void _onServiceChanged() => notifyListeners();

  List<CartItem> get items => service.items;
  bool get isEmpty => items.isEmpty;
  int get itemCount => items.fold(0, (s, i) => s + i.quantity);
  double get totalPrice => items.fold(0.0, (s, i) => s + i.quantity * i.product.price);

  // seleção
  double get selectedTotal => service.selectedTotal;
  bool isSelected(String productId) => service.isSelected(productId);

  void toggleSelection(String productId) => service.toggleSelection(productId);

  void incrementQuantity(String productId) => service.incrementQuantity(productId);
  void decrementQuantity(String productId) => service.decrementQuantity(productId);
  void removeProduct(String productId) => service.removeProduct(productId);
  void clearCart() => service.clear();

  @override
  void dispose() {
    service.removeListener(_onServiceChanged);
    super.dispose();
  }
}