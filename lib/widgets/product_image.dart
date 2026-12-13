import 'package:flutter/material.dart';

import '../models/product.dart';

/// Ürün görselini proje içindeki asset'ten gösterir (Image.asset).
/// Görsel bulunamazsa yedek görsel gösterilir.
class ProductImage extends StatelessWidget {
  final Product product;
  final BoxFit fit;

  const ProductImage({
    super.key,
    required this.product,
    this.fit = BoxFit.cover,
  });

  static const String placeholder = 'assets/images/placeholder.png';

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      product.assetImage,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) =>
          Image.asset(placeholder, fit: fit),
    );
  }
}
