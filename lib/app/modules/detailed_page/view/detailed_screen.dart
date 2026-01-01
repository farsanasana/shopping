import 'package:ecommerce_app/app/modules/cart/controller/cart_controller.dart';
import 'package:ecommerce_app/app/modules/detailed_page/controller/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailScreen extends GetView<ProductDetailController> {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Get.arguments ?? {};

    String image = product["image"] ?? "assets/images/tr1.png";
    String title = product["title"] ?? "Printed T-Shirt";
    String price = product["price"] ?? "₹1249";

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ------------------------------------------------------
              // MAIN IMAGE
              // ------------------------------------------------------
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 380,
                    color: Colors.white,
                    child: Image.asset(image, fit: BoxFit.cover),
                  ),
                  Positioned(
                    left: 16,
                    top: 16,
                    child: _roundBtn(Icons.arrow_back_ios, () => Get.back()),
                  ),
                  Positioned(
                    right: 16,
                    top: 16,
                    child: _roundBtn(Icons.favorite_border, () {}),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ------------------------------------------------------
              // TITLE + RATING
              // ------------------------------------------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 20, color: Colors.amber),
                        const SizedBox(width: 4),
                        const Text("4.6",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15)),
                        const SizedBox(width: 8),
                        Text("107 Reviews",
                            style: TextStyle(
                                color: Colors.grey.shade600, fontSize: 12))
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ------------------------------------------------------
              // PRICE + QUANTITY
              // ------------------------------------------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(price,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    const Text("₹1,249",
                        style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey)),
                    const SizedBox(width: 8),
                    const Text("25% OFF",
                        style: TextStyle(
                            color: Colors.red, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    _quantitySelector(),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------------------------------------------
              // SIZE SELECTOR
              // ------------------------------------------------------
              _sectionTitle("Size : Medium"),
              const SizedBox(height: 10),
              _sizeSelector(),

              const SizedBox(height: 20),

              // ------------------------------------------------------
              // ADD TO CART + BUY NOW
              // ------------------------------------------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                        child: _mainButton(
                            "ADD TO CART", Colors.black87, () {
                              // inside ProductDetailScreen (GetView<ProductDetailController>):
final cart = Get.find<CartController>();

// reading selected size and quantity from product controller:
final selectedSize = controller.selectedSize.value;
final qty = controller.quantity.value;

// product data (example)
final productId = product["id"] ?? "p123";   // provide real id if available
final title = product["title"] ?? "Product Title";
final image = product["image"] ?? "assets/images/tr1.png";
final brand = product["brand"] ?? "Brand";
final double price = double.tryParse((product["price"] ?? "1249").toString().replaceAll('₹', '')) ?? 1249.0;

// call add
cart.addItem(
  productId: productId,
  title: title,
  image: image,
  brand: brand,
  size: selectedSize,
  price: price,
  quantity: qty,
);

// show feedback
Get.snackbar("Added", "$title • $selectedSize x$qty added to cart",
  snackPosition: SnackPosition.BOTTOM);

                            })),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _mainButton(
                            "BUY NOW", const Color(0xFF7A8F3A), () {})),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------------------------------------------
              // REVIEWS (Simplified)
              // ------------------------------------------------------
              _sectionTitle("Reviews"),
              const SizedBox(height: 8),
              _singleReview("Sneha R.",
                  "I've been eyeing this T-shirt for a while. Soft and breathable..."),
              _singleReview("Lali R.",
                  "Nice quality and packaging. Arrived in 3 days..."),

              const SizedBox(height: 20),

              // ------------------------------------------------------
              // SHARE THOUGHTS
              // ------------------------------------------------------
              _sectionTitle("Share Your Thoughts!"),
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Tell us how you styled your outfit...",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _mainButton("SHARE", Colors.green.shade700, () {}),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // UI COMPONENTS
  // ------------------------------------------------------------

  Widget _roundBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration:
            const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
        child: Icon(icon, size: 18),
      ),
    );
  }

  Widget _quantitySelector() {
    return Obx(() {
      return Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(6)),
        child: Row(
          children: [
            GestureDetector(
                onTap: controller.decreaseQty,
                child: const Icon(Icons.remove, size: 18)),
            const SizedBox(width: 12),
            Text(controller.quantity.value.toString().padLeft(2, "0"),
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(width: 12),
            GestureDetector(
                onTap: controller.increaseQty,
                child: const Icon(Icons.add, size: 18)),
          ],
        ),
      );
    });
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(text,
          style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.bold)),
    );
  }

  Widget _sizeSelector() {
    final sizes = ["XS", "S", "M", "L", "XL"];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: sizes.map((size) {
          return Obx(() {
            bool isSelected = controller.selectedSize.value == size;

            return GestureDetector(
              onTap: () => controller.selectSize(size),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF7A8F3A)
                        : Colors.grey.shade400,
                    width: isSelected ? 2 : 1,
                  ),
                  color: isSelected
                      ? const Color(0xFFEAF4D4)
                      : Colors.transparent,
                ),
                child: Text(
                  size,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? const Color(0xFF7A8F3A)
                          : Colors.black87),
                ),
              ),
            );
          });
        }).toList(),
      ),
    );
  }

  Widget _mainButton(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(10)),
        alignment: Alignment.center,
        child: Text(text,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14)),
      ),
    );
  }

  Widget _singleReview(String name, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const CircleAvatar(
              radius: 20, backgroundImage: AssetImage("assets/images/dummy/reviews/Ellipse 16.png")),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(text,
                    style: const TextStyle(
                        fontSize: 13, color: Colors.grey)),
              ],
            ),
          ),

          const Icon(Icons.thumb_up_alt_outlined, size: 18),
          const SizedBox(width: 10),
          const Icon(Icons.comment_outlined, size: 18)
        ],
      ),
    );
  }
}
