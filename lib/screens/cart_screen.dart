import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/cart_model.dart';

/// -------------------------------------------------------
/// CartScreen — SHARED STATE consumer
/// -------------------------------------------------------
///
/// I read from the same CartModel that ProductCard writes to.
/// Neither widget knows about the other — I keep the coupling low
/// by communicating through the shared ChangeNotifier provided
/// higher up the tree.
///
/// PROVIDER USAGE:
///   `context.watch<CartModel>()`
///     → I use this in build() so the screen rebuilds whenever the
///       cart changes (items added, removed, cleared).
///
///   `context.read<CartModel>()`
///     → I use this inside onPressed callbacks (remove, clear) because
///       callbacks should never subscribe — they just fire actions.
/// -------------------------------------------------------

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // I `watch` so this entire screen rebuilds when the cart changes.
    final cart = context.watch<CartModel>();
    final theme = Theme.of(context);
    final cartItems = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        centerTitle: false,
        actions: [
          if (cartItems.isNotEmpty)
            TextButton.icon(
              // I use `read` for a one-shot action in a callback.
              onPressed: () => context.read<CartModel>().clearCart(),
              icon: const Icon(Icons.delete_sweep_outlined),
              label: const Text('Clear'),
            ),
        ],
      ),
      body: cartItems.isEmpty
          ? _buildEmptyState(context)
          : _buildCartList(context, cart, cartItems, theme),
    );
  }

  /// ── Empty cart placeholder ──
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'Your cart is empty',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add some products from the shop!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ],
      ),
    );
  }

  /// ── Cart content with totals ──
  Widget _buildCartList(
    BuildContext context,
    CartModel cart,
    List cartItems,
    ThemeData theme,
  ) {
    return Column(
      children: [
        // ── Item list ──
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: cartItems.length,
            separatorBuilder: (_, a) => const Divider(height: 1),
            itemBuilder: (_, index) {
              final item = cartItems[index];
              return ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                leading: Text(
                  item.product.emoji,
                  style: const TextStyle(fontSize: 32),
                ),
                title: Text(
                  item.product.name,
                  style: theme.textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '\$${item.product.price.toStringAsFixed(2)} × ${item.quantity}',
                  style: theme.textTheme.bodySmall,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '\$${item.lineTotal.toStringAsFixed(2)}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // ── Decrease quantity by one ──
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, size: 22),
                      // I use `read` for an action in a callback.
                      onPressed: () => context
                          .read<CartModel>()
                          .removeSingleItem(item.product.id),
                      tooltip: 'Remove one',
                      visualDensity: VisualDensity.compact,
                    ),
                    // ── Remove product entirely ──
                    IconButton(
                      icon: Icon(
                        Icons.delete_outline,
                        size: 22,
                        color: theme.colorScheme.error,
                      ),
                      // I use `read` for an action in a callback.
                      onPressed: () => context
                          .read<CartModel>()
                          .removeProduct(item.product.id),
                      tooltip: 'Remove product',
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // ── Totals section ──
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Items',
                      style: theme.textTheme.bodyLarge,
                    ),
                    Text(
                      '${cart.totalItems}',
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Price',
                      style: theme.textTheme.titleLarge,
                    ),
                    Text(
                      '\$${cart.totalPrice.toStringAsFixed(2)}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      // In a real app I would take this to checkout.
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Checkout not implemented — it\'s a demo!'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    icon: const Icon(Icons.payment),
                    label: const Text('Checkout'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
