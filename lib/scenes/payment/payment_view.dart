import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/design_system/app_colors.dart';
import '../../core/design_system/app_text_styles.dart';
import '../../core/design_system/app_spacing.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/payment_method_card.dart';
import '../../core/widgets/payment_placeholder.dart';
import '../cart/cart_viewmodel.dart';

class PaymentView extends StatefulWidget {
  const PaymentView({super.key});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  final _cardNumberController = TextEditingController();
  final _cardNameController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  
  int _selectedPaymentMethod = 0;
  bool _isProcessing = false;

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardNameController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  void _processPayment() {
    setState(() => _isProcessing = true);
    
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isProcessing = false);
        
        // Limpa o carrinho
        context.read<CartViewModel>().clearCart();
        
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text('Pagamento Realizado!'),
            content: const Text('Seu pedido foi confirmado com sucesso.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Fecha dialog
                  Navigator.pop(context); // Volta para tela anterior
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagamento', style: TextStyle(color: AppColors.titleColor, fontWeight: FontWeight.w800, fontSize: 20)),
        backgroundColor: AppColors.surface,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppColors.titleColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Método de Pagamento', style: AppTextStyles.h2),
            const SizedBox(height: AppSpacing.md),
            
            // Métodos de pagamento
            PaymentMethodCard(
              icon: Icons.credit_card,
              title: 'Cartão de Crédito',
              isSelected: _selectedPaymentMethod == 0,
              onTap: () => setState(() => _selectedPaymentMethod = 0),
            ),
            const SizedBox(height: AppSpacing.sm),
            PaymentMethodCard(
              icon: Icons.pix,
              title: 'PIX',
              isSelected: _selectedPaymentMethod == 1,
              onTap: () => setState(() => _selectedPaymentMethod = 1),
            ),
            const SizedBox(height: AppSpacing.sm),
            PaymentMethodCard(
              icon: Icons.account_balance,
              title: 'Boleto Bancário',
              isSelected: _selectedPaymentMethod == 2,
              onTap: () => setState(() => _selectedPaymentMethod = 2),
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Formulário de cartão (se cartão selecionado)
            if (_selectedPaymentMethod == 0) ...[
              Text('Dados do Cartão', style: AppTextStyles.h2),
              const SizedBox(height: AppSpacing.md),
              
              CustomTextField(
                label: 'Número do Cartão',
                controller: _cardNumberController,
                keyboardType: TextInputType.number,
                prefixIcon: const Icon(Icons.credit_card),
              ),
              const SizedBox(height: AppSpacing.md),
              
              CustomTextField(
                label: 'Nome no Cartão',
                controller: _cardNameController,
                prefixIcon: const Icon(Icons.person),
              ),
              const SizedBox(height: AppSpacing.md),
              
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Validade (MM/AA)',
                      controller: _expiryController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CustomTextField(
                      label: 'CVV',
                      controller: _cvvController,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                    ),
                  ),
                ],
              ),
            ],
            
            if (_selectedPaymentMethod == 1)
              const PaymentPlaceholder(
                icon: Icons.qr_code_2,
                message: 'Escaneie o QR Code para pagar',
              ),
            
            if (_selectedPaymentMethod == 2)
              const PaymentPlaceholder(
                icon: Icons.receipt_long,
                iconSize: 80,
                message: 'Código de barras do boleto será gerado após confirmar',
              ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Seção de endereço de entrega exemplo
            Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Local de entrega', style: AppTextStyles.subtitle),
                  const SizedBox(height: 8),
                  Text(
                    'Endereço: 505 Sul, Alameda 23, Palmas-TO',
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        // Exemplo simples: mostrar diálogo. Substitua por navegação para seleção real.
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Selecionar outro endereço'),
                            content: const Text('Insira o novo endereço de entrega.'),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Fechar')),
                            ],
                          ),
                        );
                      },
                      child: const Text('Selecionar outro endereço'),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            CustomButton(
              text: 'Confirmar Pagamento',
              isLoading: _isProcessing,
              onPressed: _processPayment,
            ),
          ],
        ),
      ),
    );
  }
}