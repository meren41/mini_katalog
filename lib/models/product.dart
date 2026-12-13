/// Ürün veri modeli.
///
/// JSON verisi [Product.fromJson] ile nesneye, [toJson] ile tekrar JSON'a
/// dönüştürülür.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final double price;
  final String currency;
  final String image;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    this.specs = const {},
  });

  /// JSON'daki görsel adresinin projedeki asset karşılığı.
  ///
  /// Örn: `https://wantapi.com/assets/images/iphone.png`
  ///   →  `assets/images/products/iphone.jpg`
  String get assetImage {
    final fileName = image.split('/').last.split('.').first;
    return 'assets/images/products/$fileName.jpg';
  }

  /// Ürünün kategorisi (isimden türetilir, filtreleme için).
  String get category {
    final lower = name.toLowerCase();
    if (lower.contains('iphone')) return 'iPhone';
    if (lower.contains('macbook') || lower.contains('imac')) return 'Mac';
    if (lower.contains('ipad')) return 'iPad';
    if (lower.contains('watch')) return 'Watch';
    return 'Aksesuar';
  }

  /// Fiyatı "$1,299" biçiminde gösterir.
  String get formattedPrice => formatPrice(price);

  /// Herhangi bir tutarı "$1,299" biçiminde metne çevirir.
  static String formatPrice(double amount) {
    final whole = amount.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (var i = 0; i < whole.length; i++) {
      if (i > 0 && (whole.length - i) % 3 == 0) buffer.write(',');
      buffer.write(whole[i]);
    }
    return '\$$buffer';
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'] as Map<String, dynamic>? ?? {};
    return Product(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: _parsePrice(json['price']),
      currency: json['currency'] as String? ?? 'USD',
      image: json['image'] as String? ?? '',
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'tagline': tagline,
    'description': description,
    'price': formattedPrice,
    'currency': currency,
    'image': image,
    'specs': specs,
  };

  /// API fiyatı "$2,499" gibi metin olarak gönderir; sayıya çeviririz.
  static double _parsePrice(dynamic value) {
    if (value is num) return value.toDouble();
    final cleaned = value.toString().replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }
}
