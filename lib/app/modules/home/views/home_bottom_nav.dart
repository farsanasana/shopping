import 'package:ecommerce_app/app/modules/home/controllers/bottom_nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavController>();

    return Container(
      margin: const EdgeInsets.only(bottom: 14, left: 16, right: 16),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _navItem(Icons.home_filled, 0, controller),
          _navItem(Icons.favorite_border, 1, controller),
          _navItem(Icons.shopping_cart_outlined, 2, controller),
          _navItem(Icons.person_2_outlined, 3, controller),
        
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, int index, BottomNavController controller) {
    const oliveGreen = Color(0xFF7A8F3A);

    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Obx(() {
        bool active = controller.selectedIndex.value == index;
        return Icon(
          icon,
          size: 28,
          color: active ? oliveGreen : Colors.grey.shade600,
        );
      }),
    );
  }
}
