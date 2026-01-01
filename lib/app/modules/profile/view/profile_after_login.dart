import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/profile_controller.dart';
import '../../../core/constants/app_colors.dart';

class ProfileAfterLogin extends StatelessWidget {
  const ProfileAfterLogin({super.key});

  @override
  Widget build(BuildContext context) {
   final controller = Get.find<ProfileController>();


    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              children: [
                // Header
             Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      "PROFILE",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
    ),
    GestureDetector(
      onTap: () {
        Get.toNamed('/settings');
      },
      child: const Icon(Icons.settings),
    ),
  ],
),


                Divider(color: Colors.grey.shade400),

                const SizedBox(height: 16),

                // User Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                   CircleAvatar(
  radius: 36,
  backgroundColor: Colors.grey.shade300,
  backgroundImage: controller.image.value.isNotEmpty
      ? NetworkImage(controller.image.value)
      : null,
  child: controller.image.value.isEmpty
      ? const Icon(Icons.person, size: 36, color: Colors.grey)
      : null,
),

                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("User Info",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text("Name: ${controller.name.value}"),
                            Text("Email: ${controller.email.value}"),
                            Text("Phone: ${controller.phone.value}"),
                            Text(
                                "Member Since: ${controller.memberSince.value}"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                _menuTile(Icons.edit, "EDIT PROFILE", onTap: () {
                  if (!Get.isRegistered<ProfileController>()) {
      Get.put(ProfileController());
    }
                  Get.toNamed('/edit-profile');
                }),
                _menuTile(Icons.location_on, "SAVED ADDRESS"),
                _menuTile(Icons.shopping_bag, "MY ORDERS"),
                _menuTile(Icons.favorite, "WISHLIST"),
                _menuTile(Icons.payment, "PAYMENTS"),

                const Spacer(),

                _menuTile(Icons.help_outline, "HELP & SUPPORT"),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _menuTile(IconData icon, String title,{VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.oliveGreen),
            const SizedBox(width: 16),
            Text(title,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
