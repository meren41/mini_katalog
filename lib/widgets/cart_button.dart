import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../routes.dart';

/// Sepet ikonu; sepetteki ürün sayısını rozet olarak gösterir.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: Cart.instance,
      builder: (context, _) {
        final count = Cart.instance.itemCount;
        return IconButton(
          tooltip: 'Sepet',
          onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          icon: Badge(
            isLabelVisible: count > 0,
            backgroundColor: cs.primary,
            textColor: cs.onPrimary,
            label: Text('$count'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
        );
      },
    );
  }
}
