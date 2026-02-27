import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

/// -------------------------------------------------------
/// CartModel — SHARED STATE (Provider + ChangeNotifier)
/// -------------------------------------------------------
///
/// WHY SHARED STATE?
/// I use the cart from multiple widgets that live in different
/// parts of the widget tree:
///   • The ProductCard adds items to the cart.
///   • The CartBadge in the AppBar shows the item count.
///   • The CartScreen displays the full cart contents.
///
/// Because these widgets do NOT share a parent-child relationship,
/// lifting state up with setState would be impractical. Instead I
/// store the cart in a ChangeNotifier provided near the root of the
/// tree so any descendant can read or watch it via Provider.
///
/// KEY PROVIDER CONCEPTS DEMONSTRATED:
///   `context.watch<CartModel>()`  → rebuilds widget when cart changes
///   `context.read<CartModel>()`   → one-shot access, used in callbacks
/// -------------------------------------------------------

class CartModel extends ChangeNotifier {
  /// Internal map: productId → CartItem
  final Map<String, CartItem> _items = {};

  /// Public read-only view of cart items.
  Map<String, CartItem> get items => Map.unmodifiable(_items);

  /// Total number of individual items (sum of all quantities).
  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  /// Total price of everything in the cart.
  double get totalPrice =>
      _items.values.fold(0.0, (sum, item) => sum + item.lineTotal);

  /// Add a product with a given quantity.
  /// If the product is already in the cart, increment its quantity.
  void addProduct(Product product, int quantity) {
    if (quantity <= 0) return;

    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += quantity;
    } else {
      _items[product.id] = CartItem(product: product, quantity: quantity);
    }

    // I notify all listeners (CartBadge, CartScreen, etc.) to rebuild.
    notifyListeners();
  }

  /// Remove one unit of a product. Removes the entry entirely if qty hits 0.
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;

    final item = _items[productId]!;
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  /// Remove a product entirely regardless of quantity.
  void removeProduct(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  /// Empty the cart.
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
