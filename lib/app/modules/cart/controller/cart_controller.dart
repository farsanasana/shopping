import 'package:ecommerce_app/app/modules/cart/model/cart_item.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';


class CartController extends GetxController {
  final _items = <CartItem>[].obs;
  final _uuid = const Uuid();

  List<CartItem> get items => _items.toList();
  int get itemCount => _items.fold(0, (sum, i) => sum + i.quantity);
  double get totalPrice => _items.fold(0.0, (sum, i) => sum + i.lineTotal);

  // find existing item by productId + size (so same product different size are separate)
  CartItem? _findSame(String productId, String size) {
    try {
      return _items.firstWhere((i) => i.productId == productId && i.size == size);
    } catch (e) {
      return null;
    }
  }

  /// Add item to cart. If same product & size exists -> increase qty
  void addItem({
    required String productId,
    required String title,
    required String image,
    required String brand,
    required String size,
    required double price,
    int quantity = 1,
  }) {
    final existing = _findSame(productId, size);
    if (existing != null) {
      existing.quantity += quantity;
      _items.refresh();
      return;
    }

    final cartItem = CartItem(
      id: _uuid.v4(),
      productId: productId,
      title: title,
      image: image,
      brand: brand,
      size: size,
      price: price,
      quantity: quantity,
    );

    _items.add(cartItem);
  }

  void removeItem(String id) {
    _items.removeWhere((i) => i.id == id);
  }

  void clearCart() {
    _items.clear();
  }

  void increaseQuantity(String id) {
    final item = _items.firstWhereOrNull((i) => i.id == id);
    if (item != null) {
      item.quantity++;
      _items.refresh();
    }
  }

  void decreaseQuantity(String id) {
    final item = _items.firstWhereOrNull((i) => i.id == id);
    if (item != null && item.quantity > 1) {
      item.quantity--;
      _items.refresh();
    } else if (item != null && item.quantity == 1) {
      removeItem(id); // optional: remove when qty reaches 0
    }
  }

  // update quantity directly
  void updateQuantity(String id, int qty) {
    final item = _items.firstWhereOrNull((i) => i.id == id);
    if (item != null) {
      item.quantity = qty.clamp(1, 999);
      _items.refresh();
    }
  }
}
