import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../home/home_factory.dart';
import '../cart/cart_factory.dart';
import '../cart/cart_service.dart';
import '../cart/cart_viewmodel.dart';
import '../settings/settings_view.dart';
import '../payment/payment_view.dart';

class MainContainerView extends StatefulWidget {
  final VoidCallback onLogout;
  final CartService cartService;

  const MainContainerView({
    super.key,
    required this.onLogout,
    required this.cartService,
  });

  @override
  State<MainContainerView> createState() => _MainContainerViewState();
}

class _MainContainerViewState extends State<MainContainerView> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    
    _pages = [
      HomeFactory.create(widget.cartService),
      CartFactory.create(widget.cartService, _navigateToPayment),
      SettingsView(onLogout: widget.onLogout),
    ];
  }

  void _navigateToPayment() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PaymentView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}