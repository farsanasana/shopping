import 'package:ecommerce_app/app/core/constants/app_urls.dart';
import 'package:ecommerce_app/app/data/services/api_service.dart';
import 'package:ecommerce_app/app/modules/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfileController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  final isLoading = false.obs;

  late ProfileController profileController;

  @override
  void onInit() {
    super.onInit();

    profileController = Get.find<ProfileController>();

    nameController.text = profileController.name.value;
    phoneController.text = profileController.phone.value;
    emailController.text = profileController.email.value;
  }

  Future<void> updateProfile() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) throw Exception("Not logged in");

    final response = await ApiService.patch(
      AppUrls.updateProfileUrl,
      token,
      {
        "name": nameController.text.trim(),
        "phone": phoneController.text.trim(),
        "email": emailController.text.trim(),
      },
    );

    if (response["success"] == true) {
      Get.find<ProfileController>().fetchProfile();
      Get.snackbar("Success", "Profile updated");
      Get.back();
    }
  } catch (e) {
    Get.snackbar("Error", e.toString());
  }
}


  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
