import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../design_system/app_spacing.dart';
import '../design_system/app_text_styles.dart';
import '../design_system/app_colors.dart';

String? _resolveImage(dynamic p) {
  try { final v = p.imageUrl; if (v != null) return v as String; } catch (_) {}
  try { final v = p.image; if (v != null) return v as String; } catch (_) {}
  try { final v = p.thumbnail; if (v != null) return v as String; } catch (_) {}
  return null;
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onAdd;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final image = _resolveImage(product);

    return SizedBox(
      width: double.infinity,
      child: Card(
        margin: const EdgeInsets.all(6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        clipBehavior: Clip.antiAlias,
        elevation: 3,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // imagem reduzida
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1.2, // menor que antes, card mais compacto
                    child: image != null
                        ? (image.startsWith('http')
                            ? Image.network(image, fit: BoxFit.cover, width: double.infinity, errorBuilder: (_, __, ___) => _placeholder())
                            : Image.asset(image, fit: BoxFit.cover, width: double.infinity, errorBuilder: (_, __, ___) => _placeholder()))
                        : _placeholder(),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.center,
                          colors: [Colors.black.withOpacity(0.35), Colors.transparent],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 6)],
                      ),
                      child: Text(
                        'R\$ ${product.price.toStringAsFixed(2)}',
                        style: AppTextStyles.button.copyWith(color: AppColors.onPrimary, fontSize: 13),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Material(
                      color: Colors.white.withOpacity(0.85),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {},
                        child: const Padding(
                          padding: EdgeInsets.all(5),
                          child: Icon(Icons.favorite_border, size: 18, color: Colors.redAccent),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // conteúdo abaixo da imagem
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.title,
                        style: AppTextStyles.title.copyWith(fontSize: 15),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _placeholder() => Container(
        color: Colors.grey.shade100,
        child: const Center(child: Icon(Icons.image_not_supported, color: Colors.grey, size: 36)),
      );
}
