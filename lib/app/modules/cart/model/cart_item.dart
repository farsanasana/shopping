class CartItem {
  final String id;         // unique id for cart item entry
  final String productId;  // product identifier (from backend)
  final String title;
  final String image;
  final String brand;
  final String size;
  final double price;      // single unit price (after discount)
  int quantity;            // mutable quantity

  CartItem({
    required this.id,
    required this.productId,
    required this.title,
    required this.image,
    required this.brand,
    required this.size,
    required this.price,
    required this.quantity,
  });

  double get lineTotal => price * quantity;
}
