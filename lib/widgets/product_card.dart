import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../state/cart_model.dart';

/// -------------------------------------------------------
/// ProductCard Widget — LOCAL STATE (setState)
/// -------------------------------------------------------
///
/// WHY LOCAL STATE?
/// I keep the quantity selector (+/−) as local state because it is
/// ONLY relevant to this single card. No other widget in the tree
/// needs the "pending" quantity before the user taps "Add to Cart".
///
/// Rules of thumb for local state:
///   • The data is only used inside one widget.
///   • No sibling or parent widget needs to read it.
///   • It resets naturally when the widget is removed from the tree.
///
/// I use a StatefulWidget with plain `setState` — no Provider
/// needed. Once the user taps "Add to Cart", I push the chosen
/// quantity into the shared CartModel via `context.read`.
///
/// NOTE: I use `context.read<CartModel>()` (not `watch`) inside
/// the onPressed callback because I am performing an ACTION, not
/// subscribing to changes. `read` is the right choice whenever
/// I'm inside event handlers, onPressed, onTap, etc.
/// -------------------------------------------------------

class ProductCard extends StatefulWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  /// ── LOCAL STATE ──
  /// I keep this quantity only inside this widget.
  /// It is NOT shared with anyone. Pure setState.
  int _quantity = 1;

  void _increment() {
    setState(() {
      _quantity++;
    });
  }

  void _decrement() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  void _addToCart() {
    // ── SHARED STATE (write) ──
    // I use `context.read` to grab CartModel WITHOUT subscribing.
    // This is perfect for one-shot actions like button presses.
    context.read<CartModel>().addProduct(widget.product, _quantity);

    // I reset my local quantity after adding.
    setState(() {
      _quantity = 1;
    });

    // I show feedback via SnackBar.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Added ${widget.product.name} to cart',
        ),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Product header ──
            Row(
              children: [
                Text(product.emoji, style: const TextStyle(fontSize: 36)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        product.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ── Price + quantity + add button ──
            Row(
              children: [
                // Price
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                // ── LOCAL STATE: quantity selector ──
                // I only call setState here — no Provider involved.
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: theme.colorScheme.surfaceContainerHighest,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: _decrement,
                        visualDensity: VisualDensity.compact,
                        tooltip: 'Decrease quantity',
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          '$_quantity',
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: _increment,
                        visualDensity: VisualDensity.compact,
                        tooltip: 'Increase quantity',
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // ── SHARED STATE: add to cart ──
                FilledButton.tonalIcon(
                  onPressed: _addToCart,
                  icon: const Icon(Icons.add_shopping_cart, size: 18),
                  label: const Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
