import 'package:ecommerce_app/app/modules/auth/controller/auth_controller.dart';
import 'package:ecommerce_app/app/modules/cart/controller/cart_controller.dart';
import 'package:ecommerce_app/app/modules/home/controllers/bottom_nav_controller.dart';
import 'package:ecommerce_app/app/modules/profile/controller/profile_controller.dart';
import 'package:ecommerce_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // ⭐ IMPORTANT — Initialize Cart Controller
  Get.put(CartController(), permanent: true);

  Get.put(ProfileController(), permanent: true);
 Get.put(AuthController(), permanent: true); 
  Get.put(BottomNavController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      getPages: AppPages.routes,
    );
  }
}
