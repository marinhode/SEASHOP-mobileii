import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/design_system/app_colors.dart';
import '../../core/design_system/app_spacing.dart';
import '../../core/widgets/product_card.dart';
import '../../core/widgets/loading_widget.dart';
import '../../core/widgets/category_dropdown.dart';
import '../product_detail/product_detail_factory.dart';
import 'home_viewmodel.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().loadProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Sea Shop', style: TextStyle(color: AppColors.titleColor, fontWeight: FontWeight.w800, fontSize: 20)),
        backgroundColor: AppColors.surface,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppColors.titleColor),
      ),
      body: Consumer<HomeViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.state == HomeState.loading) {
            return const LoadingWidget(message: 'Carregando produtos...');
          }

          if (viewModel.state == HomeState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: AppColors.error),
                  const SizedBox(height: 16),
                  Text('Erro: ${viewModel.errorMessage}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => viewModel.loadProducts(),
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Filtro de categorias
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: CategoryDropdown(
                  selectedCategory: viewModel.selectedCategory,
                  categories: viewModel.categories,
                  onChanged: (category) => viewModel.filterByCategory(category),
                ),
              ),
              
              // Grid de produtos
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.84, // antes estava 0.7, aumentando para deixar o card mais compacto
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),

                  itemCount: viewModel.products.length,
                  itemBuilder: (context, index) {
                    final product = viewModel.products[index];
                    return ProductCard(
                      product: product,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailFactory.create(
                              product,
                              viewModel.cartService,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}