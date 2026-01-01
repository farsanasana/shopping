import 'package:ecommerce_app/app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/cart_controller.dart';

class CartScreen extends GetView<CartController> {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SafeArea(
        child: Obx(() {
          final items = controller.items;

          return Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              children: [
                // ---------------- HEADER ----------------
                const SizedBox(height: 10),
                const Text(
                  "CART",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Divider(color: Colors.grey.shade400),

                if (items.isEmpty)
                  const Expanded(
                    child: Center(
                      child: Text("Your cart is empty",
                          style: TextStyle(fontSize: 16)),
                    ),
                  )
                else
                  Expanded(
                    child: ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) =>
                          Divider(color: Colors.grey.shade300, height: 22),
                      itemBuilder: (_, idx) {
                        final it = items[idx];
                        return Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                it.image,
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),

                            // PRODUCT DETAILS
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    it.title,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    it.brand,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    "₹${it.price.toStringAsFixed(0)}",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // QUANTITY BOX
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: AppColors.oliveGreen),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        GestureDetector(
                                          onTap: () => controller
                                              .decreaseQuantity(it.id),
                                          child: const Icon(Icons.remove,
                                              size: 18),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          it.quantity.toString().padLeft(2, "0"),
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w700),
                                        ),
                                        const SizedBox(width: 8),
                                        GestureDetector(
                                          onTap: () => controller
                                              .increaseQuantity(it.id),
                                          child: const Icon(Icons.add,
                                              size: 18),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // DELETE ICON
                            IconButton(
                                onPressed: () =>
                                    controller.removeItem(it.id),
                                icon: const Icon(Icons.delete_outline)),
                          ],
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 10),

                // ---------------- BUTTONS ROW ----------------
                if (items.isNotEmpty)
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.oliveGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => Get.back(),
                          child: const Text("CONTINUE SHOPPING"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.oliveGreen),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: controller.clearCart,
                          child: Text(
                            "CLEAR CART",
                            style:
                                TextStyle(color: AppColors.oliveGreen),
                          ),
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: 20),

                // ---------------- SUMMARY ----------------
                Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "SUMMARY",
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey.shade700),
                    )),
                const SizedBox(height: 12),

                // PROMO CODE FIELD
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Enter Promo Code",
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.oliveGreen,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text("APPLY"),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // TOTAL ITEMS + DISCOUNT
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total Item",
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600)),
                    Text(
                      items.length.toString().padLeft(2, "0"),
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600),
                    )
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text("Coupon Code",
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600)),
                    Text("20%",
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600)),
                  ],
                ),

                const SizedBox(height: 16),
                Divider(color: Colors.grey.shade400),

                // ---------------- TOTAL PRICE ----------------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                    Obx(() => Text(
                          "₹${controller.totalPrice.toStringAsFixed(0)}",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        )),
                  ],
                ),

                const SizedBox(height: 16),

                // CHECKOUT BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.oliveGreen,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "GO TO CHECKOUT   ₹45,980",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                Text.rich(
                  TextSpan(
                    text: "Not Ready To Checkout? ",
                    style: TextStyle(color: Colors.grey.shade700),
                    children: const [
                      TextSpan(
                        text: "Continue Shopping",
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          );
        }),
      ),
    );
  }
}
