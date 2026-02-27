import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/cart_model.dart';

/// -------------------------------------------------------
/// CartBadge Widget
/// -------------------------------------------------------
///
/// I use this icon button in the AppBar to show the total number
/// of items currently in the cart as a badge overlay.
///
/// PROVIDER USAGE:
///   `context.watch<CartModel>()`
///   ─────────────────────────
///   I use `watch` here because this widget MUST rebuild every
///   time the cart changes so the badge count stays up to date.
///
///   `watch` = "subscribe" — rebuild me when the model notifies.
///   `read`  = "just give me the value once" — I use it in callbacks.
/// -------------------------------------------------------

class CartBadge extends StatelessWidget {
  final VoidCallback onPressed;

  const CartBadge({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    // I use `watch` so this widget rebuilds whenever CartModel calls notifyListeners().
    final cart = context.watch<CartModel>();

    return IconButton(
      icon: Badge(
        // I hide the badge when the cart is empty.
        isLabelVisible: cart.totalItems > 0,
        label: Text(
          cart.totalItems.toString(),
          style: const TextStyle(fontSize: 10),
        ),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
      onPressed: onPressed,
      tooltip: 'View Cart',
    );
  }
}
