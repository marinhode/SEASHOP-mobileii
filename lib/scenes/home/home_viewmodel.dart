import 'package:flutter/foundation.dart';
import '../../models/product.dart';
import 'home_service.dart';
import '../cart/cart_service.dart';

enum HomeState { loading, loaded, error }

class HomeViewModel extends ChangeNotifier {
  final HomeService service;
  final CartService cartService;
  
  HomeState _state = HomeState.loading;
  List<Product> _products = [];
  List<String> _categories = [];
  String? _selectedCategory;
  String? _errorMessage;

  HomeState get state => _state;
  List<Product> get products => _products;
  List<String> get categories => _categories;
  String? get selectedCategory => _selectedCategory;
  String? get errorMessage => _errorMessage;

  HomeViewModel({required this.service, required this.cartService});

  Future<void> loadProducts() async {
    _state = HomeState.loading;
    notifyListeners();

    try {
      _categories = await service.fetchCategories();
      
      if (_selectedCategory != null) {
        _products = await service.fetchProductsByCategory(_selectedCategory!);
      } else {
        _products = await service.fetchProducts();
      }
      
      _state = HomeState.loaded;
    } catch (e) {
      _state = HomeState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> filterByCategory(String? category) async {
    _selectedCategory = category;
    await loadProducts();
  }
}