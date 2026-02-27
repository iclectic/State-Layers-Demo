// -------------------------------------------------------
// Product Model
// -------------------------------------------------------
// I use a simple immutable data class to represent a shop product.
// This is plain Dart — no state management involved.
// I think of it as the "schema" for what a product looks like.
// -------------------------------------------------------

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String emoji; // I use emoji instead of images for simplicity

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
  });
}

/// I use a small fake catalogue throughout the app.
/// In a real app I would fetch this from an API.
final List<Product> fakeCatalogue = [
  const Product(
    id: '1',
    name: 'Wireless Headphones',
    description: 'Noise-cancelling over-ear headphones',
    price: 79.99,
    emoji: '🎧',
  ),
  const Product(
    id: '2',
    name: 'Mechanical Keyboard',
    description: 'RGB backlit, cherry switches',
    price: 129.99,
    emoji: '⌨️',
  ),
  const Product(
    id: '3',
    name: 'USB-C Hub',
    description: '7-in-1 multiport adapter',
    price: 49.99,
    emoji: '🔌',
  ),
  const Product(
    id: '4',
    name: 'Laptop Stand',
    description: 'Adjustable aluminium stand',
    price: 39.99,
    emoji: '💻',
  ),
  const Product(
    id: '5',
    name: 'Webcam HD',
    description: '1080p with built-in mic',
    price: 59.99,
    emoji: '📷',
  ),
  const Product(
    id: '6',
    name: 'Mouse Pad XL',
    description: 'Extended desk mat, anti-slip',
    price: 19.99,
    emoji: '🖱️',
  ),
];
