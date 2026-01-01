import 'package:ecommerce_app/app/modules/category/controller/category_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryScreen extends GetView<CategoryController> {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16), // EXACT SPACING
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                /// ---------- HEADER ----------
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: const Icon(Icons.arrow_back_ios, size: 20),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      "CATEGORY",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.search, size: 22),
                  ],
                ),

                const SizedBox(height: 20),

                /// ---------- CATEGORY CARDS ----------
                Obx(
                  () => Column(
                    children: controller.categories.map((item) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12), // EXACT GAP
                        child: GestureDetector(
                          onTap: () {
                                final i = controller.categories.indexOf(item);

    if (i == 1) {
      Get.toNamed('/men');
    } else if (i == 2) {
      Get.toNamed('/women');
    } else if (i == 3) {
      Get.toNamed('/everyone');
    } else if (i == 4) {
      Get.toNamed('/accessories');
    }
                            // HANDLE CATEGORY TAP
                          },
                          child: _buildCategoryCard(
                            image: item["image"] as String,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 12),

                /// ---------- SUB CATEGORY TITLE ----------
                const Text(
                  "SUB CATEGORY",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                /// ---------- SUB CATEGORY GRID ----------
                Obx(
                  () => GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.subCategories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 170 / 150, // EXACT SIZE RATIO
                        ),
                    itemBuilder: (context, index) {
                      final s = controller.subCategories[index];
                      return _buildSubCategoryCard(
                        title: s["title"] as String,
                        image: s["image"] as String,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// CATEGORY CARD UI
  Widget _buildCategoryCard({required String image}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 157,
        width: double.infinity, // IMPORTANT
        decoration: const BoxDecoration(color: Colors.black12),
        child: Image.asset(
          image,
          fit: BoxFit.cover, // 🔥 FILL FULL SPACE
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }

  Widget _buildSubCategoryCard({required String title, required String image}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Image.asset(
            image,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            alignment: Alignment.bottomLeft,
            padding: const EdgeInsets.all(8),
            color: Colors.black.withOpacity(0.25),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
