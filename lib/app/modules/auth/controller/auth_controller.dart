import 'package:ecommerce_app/app/core/constants/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  // Text Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // UI State
  final isLoading = false.obs;
  final rememberMe = false.obs;
  final isPasswordHidden = true.obs;

  // Auth State
  final isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  // ---------------- UI helpers ----------------

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  // ---------------- AUTH STATE ----------------

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    isLoggedIn.value = token != null && token.isNotEmpty;
  }

  Future<void> loginSuccess(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    isLoggedIn.value = true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    isLoggedIn.value = false;
  }

  // ---------------- SIGN UP ----------------

  Future<void> signUp() async {
    try {
      isLoading.value = true;

      final response = await ApiService.post(
        AppUrls.registerUrl,
        {
          "name": nameController.text.trim(),
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
          "password_confirmation": passwordController.text.trim(),
        },
      );

      if (response["success"] == true) {
        Get.snackbar(
          "Success",
          response["message"] ?? "Registered successfully",
        );
        Get.offNamed('/login');
      } else {
        Get.snackbar(
          "Error",
          response["message"] ?? "Registration failed",
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- SIGN IN ----------------

  Future<void> signIn() async {
    try {
      isLoading.value = true;

      final response = await ApiService.post(
        AppUrls.loginUrl,
        {
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
        },
      );

      if (response["success"] == true) {
        // IMPORTANT: backend must return token
        await loginSuccess(response["token"]);

        Get.snackbar("Success", "Login Successful");
        Get.offAllNamed('/home');
      } else {
        Get.snackbar("Error", response["message"] ?? "Login failed");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
