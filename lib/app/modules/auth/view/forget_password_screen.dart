import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [
          // ----------- BACKGROUND LEAVES -----------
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

          // ----------- TOP-LEFT BACK BUTTON (AppBar style) -----------
          Positioned(
            top: 60,
            left: 16,
            child: InkWell(
              onTap: () => Get.back(),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back_ios,
                  size: 22,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // ----------- CENTERED CONTENT -----------
          Center(
            child: SizedBox(
              height: height * 0.40, // Centers content correctly
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 40), // space under back button

                    const Text(
                      "FORGOT PASSWORD?",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 25),

                    TextField(
                      decoration: InputDecoration(
                        hintText: "Enter Your Mail id",
                        hintStyle: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 14,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.grey.shade400,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Get.toNamed('/otp'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7A8F3A),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "CONFIRM",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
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
}
