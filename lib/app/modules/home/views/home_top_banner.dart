import 'package:ecommerce_app/app/core/constants/app_colors.dart';
import 'package:ecommerce_app/app/modules/home/controllers/home_banner_controller.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';


class HomeTopBanner extends StatelessWidget {
  HomeTopBanner({super.key});

  final HomeBannerController controller = Get.find<HomeBannerController>();


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          // ⭐ Carousel
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CarouselSlider(
              items: controller.bannerImages.map((img) {
                return Image.asset(
                  img,
                  width: double.infinity,
                  fit: BoxFit.cover,
                );
              }).toList(),
              options: CarouselOptions(
                height: 250,
                autoPlay: true,
                viewportFraction: 1,
                enlargeCenterPage: false,
                padEnds: false,

                onPageChanged: (index, reason) {
                  controller.currentIndex.value = index;
                },
              ),
            ),
          ),

          const SizedBox(height: 0),

          // ⭐ Dot Indicators (Reactive)
          Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  controller.bannerImages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: controller.currentIndex.value == index ? 20 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: controller.currentIndex.value == index
                          ?AppColors.oliveGreen
                          : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
