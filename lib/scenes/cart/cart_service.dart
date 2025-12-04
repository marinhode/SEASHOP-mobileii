import 'package:flutter/foundation.dart';
import '../../models/cart_item.dart';
import '../../models/product.dart';

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];
  final Set<String> _selectedIds = {};

  List<CartItem> get items => List.unmodifiable(_items);

  List<CartItem> get selectedItems =>
      _items.where((i) => _selectedIds.contains(i.product.id.toString())).toList();

  double get selectedTotal => selectedItems.fold(
      0.0, (sum, item) => sum + item.product.price * item.quantity);

  void addProduct(Product product) {
    final pid = product.id.toString();
    final index = _items.indexWhere((i) => i.product.id.toString() == pid);
    if (index >= 0) {
      _items[index].quantity += 1;
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    final idx = _items.indexWhere((i) => i.product.id.toString() == productId);
    if (idx >= 0) {
      _items[idx].quantity += 1;
      notifyListeners();
    }
  }

  void decrementQuantity(String productId) {
    final idx = _items.indexWhere((i) => i.product.id.toString() == productId);
    if (idx >= 0) {
      final item = _items[idx];
      item.quantity = (item.quantity - 1).clamp(0, 999);
      if (item.quantity == 0) _items.removeAt(idx);
      notifyListeners();
    }
  }

  void removeProduct(String productId) {
    _items.removeWhere((i) => i.product.id.toString() == productId);
    _selectedIds.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _selectedIds.clear();
    notifyListeners();
  }

  bool isSelected(String productId) => _selectedIds.contains(productId);

  void toggleSelection(String productId) {
    if (_selectedIds.contains(productId)) {
      _selectedIds.remove(productId);
    } else {
      _selectedIds.add(productId);
    }
    notifyListeners();
  }
}