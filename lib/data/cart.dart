import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Sepetteki tek bir satır (ürün + adet).
class CartItem {
  final Product product;
  int quantity;

  CartItem(this.product, {this.quantity = 1});

  double get total => product.price * quantity;
}

/// Basit sepet simülasyonu.
///
/// Ekstra paket kullanmadan state yönetimi için Flutter'ın kendi
/// [ChangeNotifier] sınıfı kullanılır. Ekranlar [ListenableBuilder] ile
/// sepeti dinler ve değişiklikte yeniden çizilir.
class Cart extends ChangeNotifier {
  Cart._();
  static final Cart instance = Cart._();

  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  int get itemCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0, (sum, item) => sum + item.total);

  bool contains(Product product) => _items.containsKey(product.id);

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

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
