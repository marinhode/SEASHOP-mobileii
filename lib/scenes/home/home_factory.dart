import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_view.dart';
import 'home_viewmodel.dart';
import 'home_service.dart';
import '../../core/network/api_client.dart';
import '../cart/cart_service.dart';

class HomeFactory {
  static Widget create(CartService cartService) {
    final apiClient = ApiClient();
    final service = HomeService(apiClient: apiClient);
    final viewModel = HomeViewModel(service: service, cartService: cartService);

    return ChangeNotifierProvider.value(
      value: viewModel,
      child: const HomeView(),
    );
  }
}