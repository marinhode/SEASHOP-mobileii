import 'package:flutter/material.dart';
import '../../models/cart_item.dart';
import '../design_system/app_text_styles.dart';
import '../design_system/app_colors.dart';
import '../design_system/app_spacing.dart';

String? _resolveImage(dynamic p) {
  try { return p.imageUrl as String?; } catch (_) {}
  try { return p.image as String?; } catch (_) {}
  return null;
}

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final Widget? leading;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final VoidCallback? onRemove;

  const CartItemWidget({
    super.key,
    required this.item,
    this.leading,
    this.onIncrement,
    this.onDecrement,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = _resolveImage(item.product);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            if (leading != null) Padding(padding: const EdgeInsets.only(right: 12), child: leading),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 72,
                height: 72,
                child: imageUrl != null
                    ? Image.network(imageUrl, fit: BoxFit.cover)
                    : Container(color: Colors.grey.shade100, child: const Icon(Icons.image, color: Colors.grey)),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.title, style: AppTextStyles.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Text('R\$ ${item.product.price.toStringAsFixed(2)}', style: AppTextStyles.price),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: onDecrement),
                      Text('${item.quantity}', style: AppTextStyles.subtitle),
                      IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: onIncrement),
                      const Spacer(),
                      IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.error), onPressed: onRemove),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}