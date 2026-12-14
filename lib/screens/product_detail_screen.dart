import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../models/product.dart';
import '../widgets/back_app_bar.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_image.dart';

/// Ürün detay sayfası. Ürün, route argümanı olarak gelir.
class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  /// Bu üründen sepette kaç adet olduğu; buton yazısında gösterilir.
  late int _inCart = Cart.instance.quantityOf(widget.product);

  @override
  void initState() {
    super.initState();
    // Sepet sayfasında adet değişirse geri dönünce doğru sayı görünsün.
    Cart.instance.addListener(_syncFromCart);
  }

  @override
  void dispose() {
    Cart.instance.removeListener(_syncFromCart);
    super.dispose();
  }

  void _syncFromCart() {
    setState(() => _inCart = Cart.instance.quantityOf(widget.product));
  }

  /// "Sepete Ekle" butonu: ürünü sepete ekler ve sayacı setState ile günceller.
  void _addToCart() {
    Cart.instance.add(widget.product);
    setState(() => _inCart = Cart.instance.quantityOf(widget.product));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${widget.product.name} sepete eklendi'),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  /// JSON'daki özellik anahtarlarının Türkçe karşılıkları.
  static const _specLabels = {
    'chip': 'İşlemci',
    'material': 'Malzeme',
    'materials': 'Malzeme',
    'camera': 'Kamera',
    'display': 'Ekran',
    'screen': 'Ekran',
    'brightness': 'Parlaklık',
    'battery': 'Pil',
    'size': 'Boyut',
    'weight': 'Ağırlık',
    'audio': 'Ses',
    'colors': 'Renkler',
    'ports': 'Bağlantı',
    'connectivity': 'Bağlantı',
    'os': 'İşletim sis.',
    'gps': 'GPS',
    'design': 'Tasarım',
    'case': 'Kasa',
    'carbon': 'Karbon',
    'pencil': 'Kalem',
    'cancellation': 'Gürültü eng.',
    'control': 'Kontrol',
    'id': 'Kimlik',
    'sensing': 'Sensör',
    'home': 'Akıllı ev',
    'feature': 'Özellik',
    'driver': 'Sürücü',
  };

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final product = widget.product;

    return Scaffold(
      appBar: const BackAppBar(label: 'Geri', actions: [CartButton()]),
      body: ListView(
        children: [
          AspectRatio(
            aspectRatio: 1.15,
            child: ColoredBox(
              color: cs.surfaceContainerHighest,
              child: Hero(
                tag: 'product-${product.id}',
                child: ProductImage(product: product),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.tagline,
                  style: TextStyle(fontSize: 14, color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 20),
                const _SectionTitle('Açıklama'),
                Text(
                  product.description,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: cs.onSurface.withValues(alpha: 0.75),
                  ),
                ),
                if (product.specs.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const _SectionTitle('Özellikler'),
                  // IntrinsicHeight: tüm kutular aynı yükseklikte olsun.
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (i, entry) in product.specs.entries.indexed)
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
                              child: _SpecTile(
                                label: _specLabels[entry.key] ?? entry.key,
                                value: entry.value,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: cs.outlineVariant)),
          ),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fiyat',
                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                  ),
                  Text(
                    product.formattedPrice,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: FilledButton(
                  onPressed: _addToCart,
                  child: Text(
                    _inCart == 0 ? 'Sepete Ekle' : 'Sepete Ekle ($_inCart)',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _SpecTile extends StatelessWidget {
  final String label;
  final String value;

  const _SpecTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: cs.outlineVariant),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
