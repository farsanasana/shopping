import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // -------- BACKGROUND LEAVES --------
          Positioned(
            right: 70,
            bottom: 20,
            child: Image.asset(
              "assets/images/leaf_bg.png",
              height: 180,
              opacity: const AlwaysStoppedAnimation(.35),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Image.asset(
              "assets/images/leaf_bg.png",
              height: 320,
              opacity: const AlwaysStoppedAnimation(.35),
            ),
          ),

          // -------- BACK BUTTON --------
          Positioned(
            top: 60,
            left: 16,
            child: InkWell(
              onTap: () => Get.back(),
              child: const Icon(Icons.arrow_back_ios, size: 22),
            ),
          ),

          // -------- CENTERED CONTENT --------
          Center(
            child: SizedBox(
              height: height * 0.48,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 40),
                    const Text(
                      "RESET PASSWORD",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 30),

                    _passwordField("New Password"),
                    const SizedBox(height: 16),
                    _passwordField("Confirm Password"),

                    const SizedBox(height: 30),

                    // RESET BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Get.offAllNamed('/login'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7A8F3A),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "RESET PASSWORD",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _passwordField(String label) {
    return TextField(
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: const Icon(Icons.visibility_off_outlined),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
      ),
    );
  }
}
