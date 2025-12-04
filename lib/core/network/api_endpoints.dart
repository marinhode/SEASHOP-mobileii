class ApiEndpoints {
  static const String baseUrl = 'https://fakestoreapi.com';
  
  // Products
  static const String products = '/products';
  static const String categories = '/products/categories';
  static String productsByCategory(String category) => '/products/category/$category';
  static String productById(int id) => '/products/$id';
  
  // Auth
  static const String login = '/auth/login';
  
  // Users
  static const String users = '/users';
  static String userById(int id) => '/users/$id';
  
  // Cart
  static const String carts = '/carts';
  static String cartById(int id) => '/carts/$id';
  static String cartsByUser(int userId) => '/carts/user/$userId';
}