 import 'package:ecommerce_app/app/modules/auth/controller/auth_controller.dart';
import 'package:ecommerce_app/app/modules/profile/view/profile_after_login.dart';
import 'package:ecommerce_app/app/modules/profile/view/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = Get.find<AuthController>();

    return Obx(() {
      return authState.isLoggedIn.value
          ? const ProfileAfterLogin()
          : const ProfileBeforeLogin();
    });
  }
}
