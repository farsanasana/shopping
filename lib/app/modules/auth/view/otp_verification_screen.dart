import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ---------------- BACKGROUND LEAVES ----------------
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

          // ---------------- BACK BUTTON ----------------
          Positioned(
            top: 60,
            left: 16,
            child: InkWell(
              onTap: () => Get.back(),
              child: const Icon(Icons.arrow_back_ios, size: 22),
            ),
          ),

          // ---------------- CENTERED CONTENT ----------------
          Center(
            child: SizedBox(
              height: height * 0.48, // Center similar to ForgotPassword page
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 40),
                    const Text(
                      "VERIFICATION CODE",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Please confirm the security code received\non your registered email.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 25),

                    // OTP BOXES
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        4,
                        (index) => Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: const TextField(
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            decoration:
                                InputDecoration(border: InputBorder.none),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    const Text(
                      "00:29",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),

                    const SizedBox(height: 25),

                    // CONFIRM BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Get.toNamed('/reset-password'),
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
                              fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        "Send Again",
                        style: TextStyle(
                          color: Color(0xFF7A8F3A),
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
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
