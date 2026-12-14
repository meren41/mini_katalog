import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../routes.dart';

/// Sepet ikonu; sepetteki ürün sayısını rozet olarak gösterir.
///
/// Sepete ürün eklendiğinde rozetteki sayı `setState` ile güncellenir.
class CartButton extends StatefulWidget {
  const CartButton({super.key});

  @override
  State<CartButton> createState() => _CartButtonState();
}

class _CartButtonState extends State<CartButton> {
  int _count = Cart.instance.itemCount;

  @override
  void initState() {
    super.initState();
    Cart.instance.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    Cart.instance.removeListener(_onCartChanged);
    super.dispose();
  }

  /// Sepet değişince rozetteki sayıyı yeniler.
  void _onCartChanged() {
    setState(() => _count = Cart.instance.itemCount);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return IconButton(
      tooltip: 'Sepet',
      onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
      icon: Badge(
        isLabelVisible: _count > 0,
        backgroundColor: cs.primary,
        textColor: cs.onPrimary,
        label: Text('$_count'),
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}
