import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../models/product.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_image.dart';

/// Ürün detay sayfası. Ürün, route argümanı olarak gelir.
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  static const _specLabels = {
    'chip': 'İşlemci',
    'material': 'Malzeme',
    'camera': 'Kamera',
    'display': 'Ekran',
    'battery': 'Pil',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.category),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 1.2,
              child: Hero(
                tag: 'product-${product.id}',
                child: ProductImage(url: product.image, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            product.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            product.tagline,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            product.formattedPrice,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.primary,
            ),
          ),
          if (product.specs.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text('Özellikler', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: product.specs.entries
                    .map(
                      (e) => ListTile(
                        dense: true,
                        leading: const Icon(Icons.check_circle_outline),
                        title: Text(_specLabels[e.key] ?? e.key),
                        trailing: Text(
                          e.value,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
          const SizedBox(height: 20),
          Text('Açıklama', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: ListenableBuilder(
          listenable: Cart.instance,
          builder: (context, _) {
            final inCart = Cart.instance.contains(product);
            return FilledButton.icon(
              onPressed: () {
                Cart.instance.add(product);
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text('${product.name} sepete eklendi'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
              },
              icon: Icon(inCart ? Icons.check : Icons.add_shopping_cart),
              label: Text(
                inCart ? 'Sepette – bir tane daha ekle' : 'Sepete ekle',
              ),
            );
          },
        ),
      ),
    );
  }
}
