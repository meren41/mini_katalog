import 'package:flutter/material.dart';

import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/product_list_screen.dart';

/// Uygulamadaki named route tanımları.
class AppRoutes {
  static const String home = '/';
  static const String products = '/products';
  static const String detail = '/detail';
  static const String cart = '/cart';

  /// Route argümanlarını okuyup ilgili sayfayı oluşturur.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const HomeScreen(),
        );
      case products:
        // Argüman: başlangıçta seçili kategori (opsiyonel).
        final category = settings.arguments as String?;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ProductListScreen(initialCategory: category),
        );
      case detail:
        // Argüman: detayı gösterilecek ürün (zorunlu).
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ProductDetailScreen(product: product),
        );
      case cart:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const CartScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Sayfa bulunamadı'))),
        );
    }
  }
}
