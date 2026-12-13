import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  test('Product.fromJson fiyatı metinden sayıya çevirir', () {
    final product = Product.fromJson({
      'id': 6,
      'name': 'MacBook Pro 16"',
      'tagline': 'Test',
      'description': 'Açıklama',
      'price': r'$2,499',
      'currency': 'USD',
      'image': '',
      'specs': {'chip': 'M3 Max'},
    });

    expect(product.price, 2499);
    expect(product.formattedPrice, r'$2,499');
    expect(product.category, 'Mac');
    expect(product.specs['chip'], 'M3 Max');
  });
}
