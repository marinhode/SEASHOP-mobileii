import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'scenes/cart/cart_service.dart';
import 'scenes/cart/cart_viewmodel.dart';
import 'coordinators/app_coordinator.dart';

// novos imports para design system
import 'core/design_system/app_colors.dart';
import 'core/design_system/app_text_styles.dart';

void main() {
  final cartService = CartService();
  final cartViewModel = CartViewModel(service: cartService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<CartService>.value(value: cartService),
        ChangeNotifierProvider<CartViewModel>.value(value: cartViewModel),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  late final AppCoordinator coordinator;

  @override
  void initState() {
    super.initState();

    // Acessa o CartService via Provider após o primeiro frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cs = Provider.of<CartService>(context, listen: false);
      coordinator = AppCoordinator(
        navigatorKey: navigatorKey,
        cartService: cs,
      );
      coordinator.start();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Shop',
      navigatorKey: navigatorKey,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          background: AppColors.background,
          surface: AppColors.surface,
          error: AppColors.error,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.surface,
          elevation: 1,
          iconTheme: const IconThemeData(color: Colors.black87),
          titleTextStyle: AppTextStyles.h2,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: AppColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          shadowColor: AppColors.shadow,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
            textStyle: AppTextStyles.button,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
        ),
      ),
      home: const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
