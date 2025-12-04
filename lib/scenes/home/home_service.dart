import '../../core/network/api_client.dart';
import '../../models/product.dart';

class HomeService {
  final ApiClient apiClient;

  HomeService({required this.apiClient});

  Future<List<Product>> fetchProducts() async {
    final data = await apiClient.get('/products');
    return (data as List).map((json) => Product.fromJson(json)).toList();
  }

  Future<List<Product>> fetchProductsByCategory(String category) async {
    final data = await apiClient.get('/products/category/$category');
    return (data as List).map((json) => Product.fromJson(json)).toList();
  }

  Future<List<String>> fetchCategories() async {
    final data = await apiClient.get('/products/categories');
    return List<String>.from(data);
  }
}