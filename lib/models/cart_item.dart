import 'product.dart';

/// -------------------------------------------------------
/// CartItem Model
/// -------------------------------------------------------
/// I use this to represent one line-item in the shopping cart.
/// It pairs a Product with the quantity the user selected.
/// -------------------------------------------------------

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  /// I use this convenience getter for the line total (price × quantity).
  double get lineTotal => product.price * quantity;
}
