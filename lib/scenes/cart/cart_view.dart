import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/design_system/app_colors.dart';
import '../../core/design_system/app_text_styles.dart';
import '../../core/design_system/app_spacing.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/cart_item_widget.dart';
import '../../core/widgets/select_checkbox.dart';
import 'cart_viewmodel.dart';

class CartView extends StatelessWidget {
  final VoidCallback onCheckout;

  const CartView({super.key, required this.onCheckout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Carrinho', style: TextStyle(color: AppColors.titleColor, fontWeight: FontWeight.w800, fontSize: 20)),
        backgroundColor: AppColors.surface,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppColors.titleColor),
        actions: [
          Consumer<CartViewModel>(
            builder: (context, viewModel, _) {
              if (viewModel.isEmpty) return const SizedBox();
              return IconButton(
                icon: const Icon(Icons.delete_sweep),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Limpar Carrinho'),
                      content: const Text('Deseja remover todos os itens?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancelar'),
                        ),
                        TextButton(
                          onPressed: () {
                            viewModel.clearCart();
                            Navigator.pop(context);
                          },
                          child: const Text('Limpar', style: TextStyle(color: AppColors.error)),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<CartViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.shopping_cart_outlined,
              title: 'Carrinho Vazio',
              message: 'Adicione produtos ao seu carrinho para continuar',
            );
          }

          return Column(
            children: [
              // Lista de itens
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: viewModel.items.length,
                  itemBuilder: (context, index) {
                    final item = viewModel.items[index];
                    final idStr = item.product.id.toString(); // evita mismatch int vs String
                    return CartItemWidget(
                      item: item,
                      leading: SelectCheckbox(
                        value: viewModel.isSelected(idStr),
                        onChanged: (_) => viewModel.toggleSelection(idStr),
                      ),
                      onIncrement: () => viewModel.incrementQuantity(idStr),
                      onDecrement: () => viewModel.decrementQuantity(idStr),
                      onRemove: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Remover Item'),
                            content: Text('Deseja remover "${item.product.title}" do carrinho?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cancelar'),
                              ),
                              TextButton(
                                onPressed: () {
                                  viewModel.removeProduct(idStr);
                                  Navigator.pop(context);
                                },
                                child: const Text('Remover', style: TextStyle(color: AppColors.error)),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // Footer com total e botão
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Total selecionado', style: AppTextStyles.subtitle),
                              Text('R\$ ${viewModel.selectedTotal.toStringAsFixed(2)}', style: AppTextStyles.title),
                            ],
                          ),
                          Text('${viewModel.itemCount} items', style: AppTextStyles.caption),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      CustomButton(
                        text: 'Finalizar Compra',
                        onPressed: onCheckout,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}