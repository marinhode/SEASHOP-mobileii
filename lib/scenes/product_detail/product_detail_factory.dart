import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import 'product_detail_view.dart';
import 'product_detail_viewmodel.dart';
import '../cart/cart_service.dart';
import '../cart/cart_viewmodel.dart';

class ProductDetailFactory {
  static Widget create(Product product, CartService cartService) {
    return ChangeNotifierProvider(
      create: (_) => ProductDetailViewModel(
        product: product,
        cartService: cartService,
      ),
      child: const ProductDetailView(),
    );
  }
}