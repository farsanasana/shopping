import 'package:ecommerce_app/app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileBeforeLogin extends StatelessWidget {
  const ProfileBeforeLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(vertical: 28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            children: [
              const Text("PROFILE",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              Divider(color: Colors.grey.shade400),

              const SizedBox(height: 40),

              const Icon(Icons.person, size: 100, color: Colors.grey),

              const SizedBox(height: 20),

              const Text(
                "Sign in to access your orders, saved\nitems, and more.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 30),

              // SIGN IN BUTTON
              _greenButton("SIGN IN", () {
                Get.toNamed("/login");
              }),

              const SizedBox(height: 18),

              GestureDetector(
                onTap: () => Get.toNamed("/signup"),
                child: const Text("Don't have an account? Create Account",
                    style: TextStyle(
                        fontSize: 14,
                        decoration: TextDecoration.underline)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _greenButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 250,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.oliveGreen,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(text,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
