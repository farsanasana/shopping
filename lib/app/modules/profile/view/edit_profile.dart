import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileController());

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "EDIT PROFILE",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Avatar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.grey.shade300,
                    child: const Icon(Icons.camera_alt, size: 32),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _sectionTitle("PERSONAL INFORMATION"),

            _inputField(
              label: "Full Name",
              controller: controller.nameController,
            ),

            _inputField(
              label: "Contact Number",
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
            ),

            _inputField(
              label: "E-Mail Address",
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                 onPressed: controller.updateProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.oliveGreen,
                  minimumSize: const Size(double.infinity, 48),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                  child: Obx(() =>
      controller.isLoading.value
          ? const CircularProgressIndicator(color: Colors.white)
          : const Text("UPDATE PROFILE",style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),),
  ),
                ),
               
                // child: const Text(
                //   "UPDATE PROFILE",
                //   style: TextStyle(
                //       fontSize: 16, fontWeight: FontWeight.bold),
                // ),
              ),
            
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          text,
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
    );
  }

  Widget _inputField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.edit),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
