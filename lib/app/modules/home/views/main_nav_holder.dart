import 'package:ecommerce_app/app/modules/home/views/home_bottom_nav.dart';
import 'package:ecommerce_app/app/modules/profile/view/profile_main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../modules/home/controllers/bottom_nav_controller.dart';
import '../../../modules/home/views/home_view.dart';
import '../../../modules/wishlist/view/wishlist_screen.dart';
import '../../../modules/cart/views/cart_before_login.dart';
import '../../../modules/cart/views/cart_screen.dart';
import '../../../modules/profile/view/profile_screen.dart';

class MainNavHolder extends StatelessWidget {
  const MainNavHolder({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavController>();

    return Obx(() {
      return Scaffold(
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: [
            const HomeView(),
            const WishlistScreen(),
            controller.isLoggedIn.value
                ? const CartScreen()
                : const CartBeforeLogin(),
            const ProfileScreen(),
          ],
        ),
        bottomNavigationBar: const HomeBottomNav(),
      );
    });
  }
}
