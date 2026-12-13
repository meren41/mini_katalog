import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

/// Ürün verilerini sağlayan sınıf.
///
/// Gerçek bir API çağrısı yerine, https://wantapi.com/products.php
/// adresinden alınan örnek yanıt `assets/data/products.json` dosyasına
/// kaydedilmiştir. Bu dosya okunarak API isteği simüle edilir.
class ProductRepository {
  static const String bannerAsset = 'assets/images/banner.jpg';
  static const String _jsonPath = 'assets/data/products.json';

  Future<List<Product>> fetchProducts() async {
    // Ağ gecikmesini simüle et.
    await Future.delayed(const Duration(milliseconds: 400));

    final raw = await rootBundle.loadString(_jsonPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data'] as List<dynamic>;

    return list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
