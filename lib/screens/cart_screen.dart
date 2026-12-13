import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/back_app_bar.dart';
import '../widgets/product_image.dart';

/// Sepet sayfası (simülasyon).
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Cart.instance;

    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final items = cart.items;

        return Scaffold(
          appBar: const BackAppBar(label: 'Sepet'),
          body: items.isEmpty
              ? const _EmptyCart()
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: AppTheme.borderGrey,
                  ),
                  itemBuilder: (context, index) =>
                      _CartTile(item: items[index]),
                ),
          bottomNavigationBar: SafeArea(
            minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceGrey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 18,
                        color: AppTheme.textGrey,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Bu bir sipariş simülasyonudur, ödeme alınmaz.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.textGrey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (items.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text(
                        'Toplam',
                        style: TextStyle(
                          fontSize: 15,
                          color: AppTheme.textGrey,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        Product.formatPrice(cart.totalPrice),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: items.isEmpty
                      ? null
                      : () {
                          cart.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Siparişin alındı! (simülasyon)'),
                            ),
                          );
                        },
                  child: const Text('Siparişi Tamamla'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CartTile extends StatelessWidget {
  final CartItem item;

  const _CartTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: 52,
          height: 52,
          child: ProductImage(product: product),
        ),
      ),
      title: Text(
        product.name,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.tagline,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: AppTheme.textGrey),
          ),
          const SizedBox(height: 2),
          Text(
            item.quantity > 1
                ? '${product.formattedPrice}  ×${item.quantity}'
                : product.formattedPrice,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Azalt',
            onPressed: () => Cart.instance.decrease(product),
            icon: const Icon(Icons.remove_circle_outline),
            color: AppTheme.textGrey,
          ),
          IconButton(
            tooltip: 'Arttır',
            onPressed: () => Cart.instance.add(product),
            icon: const Icon(Icons.add_circle_outline),
            color: AppTheme.textGrey,
          ),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 56,
            color: AppTheme.textGrey,
          ),
          SizedBox(height: 12),
          Text(
            'Sepetin boş',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text(
            'Alışverişe başlamak için ürün ekle',
            style: TextStyle(fontSize: 13, color: AppTheme.textGrey),
          ),
        ],
      ),
    );
  }
}
