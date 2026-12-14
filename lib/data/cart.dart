import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Sepetteki bir satır (ürün + adet).
class CartItem {
  final Product product;
  int quantity;

  CartItem(this.product, {this.quantity = 1});

  double get total => product.price * quantity;
}

/// Basit sepet simülasyonu.
///
/// Ekstra paket kullanmadan state yönetimi için Flutter'ın kendi
/// [ChangeNotifier] sınıfı kullanılır. Sepet butonu ve ürün detayı sepeti
/// dinler ve değişiklikte `setState` ile kendini günceller; sepet sayfası
/// [ListenableBuilder] ile yeniden çizilir.
class Cart extends ChangeNotifier {
  Cart._();
  static final Cart instance = Cart._();

  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  int get itemCount => _items.values.fold(0, (sum, i) => sum + i.quantity);

  double get totalPrice => _items.values.fold(0, (sum, i) => sum + i.total);

  bool contains(Product product) => _items.containsKey(product.id);

  /// Bu üründen sepette kaç adet olduğu.
  int quantityOf(Product product) => _items[product.id]?.quantity ?? 0;

  void add(Product product) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity++;
    } else {
      _items[product.id] = CartItem(product);
    }
    notifyListeners();
  }

  void decrease(Product product) {
    final existing = _items[product.id];
    if (existing == null) return;
    if (existing.quantity > 1) {
      existing.quantity--;
    } else {
      _items.remove(product.id);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
