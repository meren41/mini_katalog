import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

/// Ürün verilerini sağlayan sınıf.
///
/// Gerçek bir API çağrısı yerine, https://wantapi.com/products.php
/// adresinden alınan örnek yanıt `assets/data/products.json` dosyasına
/// kaydedilmiştir. Bu dosya okunarak API simüle edilir.
class ProductRepository {
  static const String bannerUrl = 'https://wantapi.com/assets/banner.png';
  static const String _jsonPath = 'assets/data/products.json';

  List<Product>? _cache;

  Future<List<Product>> fetchProducts() async {
    if (_cache != null) return _cache!;

    // Ağ gecikmesini simüle et.
    await Future.delayed(const Duration(milliseconds: 400));

    final raw = await rootBundle.loadString(_jsonPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data'] as List<dynamic>;

    _cache = list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }
}
