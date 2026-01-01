import 'package:ecommerce_app/app/modules/splash/controllers/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // ✅ Logo Image
            ClipRect(
              
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: 0.85,
                child: Image.asset(
                  "assets/images/olive_logo.png",  // <-- replace with your image path
                  width: 220,    // adjust for perfect sizing
                  fit: BoxFit.contain,
                ),
              ),
            ),

           SizedBox(height: 0),


            // Tagline
            const Text(
              "Designed for Your Wardrobe",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
