
import 'package:ecommerce_app/app/modules/home/controllers/home_controller.dart';
import 'package:ecommerce_app/app/modules/home/views/home_bestseller_section.dart';
import 'package:ecommerce_app/app/modules/home/views/home_bottom_nav.dart';
import 'package:ecommerce_app/app/modules/home/views/home_category_section.dart';
import 'package:ecommerce_app/app/modules/home/views/home_featured_section.dart';
import 'package:ecommerce_app/app/modules/home/views/home_header_section.dart';
import 'package:ecommerce_app/app/modules/home/views/home_middle_banner.dart';
import 'package:ecommerce_app/app/modules/home/views/home_top_banner.dart';
import 'package:ecommerce_app/app/modules/home/views/home_trending_section.dart';
import 'package:ecommerce_app/app/modules/home/views/search_bar_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
        SafeArea(
          child: SingleChildScrollView(     // ⭐ FIX ADDED
            child: Column(
              children: [
                HomeHeaderSection(
                  onLocationTap: () {},
                  onNotificationTap: () {},
                  onCartTap: () {
Get.toNamed('/cart');
                  },
                ),
        
                HomeSearchBarSection(
                  onChanged: (value) {
                    print("Searching: $value");
                  },
                  onFilterTap: () {
                    print("Filter clicked");
                  },
                ),
        
                HomeTopBanner(),   // ⭐ Will now be visible properly
      HomeCategorySection(
  onWomenTap: () {
Get.toNamed('/women');    // 👈 Go to Women Screen
  },
  onMenTap: () {
   Get.toNamed('/Men'); 
  },
  onEveryoneTap: () {
    Get.toNamed('/Everyone');
  },
  onViewAllTap: () {
     Get.toNamed('/category');
  },
),

        const HomeMiddleBanner(),
          HomeTrendingSection(
          onViewAll: () {
            print("Trending View All clicked");
          },
        ),
        HomeFeaturedSection(
          onViewAll: () {
            print("Featured View All clicked");
          },
          products: [
            {
        "image": "assets/images/p1.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
            {
        "image": "assets/images/p2.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
        
            // ⭐ ROW 2
            {
        "image": "assets/images/p3.png",
        "title": "Formal",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
            {
        "image": "assets/images/p4.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
        
            // ⭐ ROW 3  (Add these TWO new cards)
            {
        "image": "assets/images/p5.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
            {
        "image": "assets/images/p6.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
          ],
        ),
        HomeMiddleBanner(),
        HomeBestsellerSection(
          onViewAll: () {
            print("Bestseller View All tapped");
          },
          products: [
            {
        "image": "assets/images/p7.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
            {
        "image": "assets/images/p8.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
        
            {
        "image": "assets/images/p9.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
            {
        "image": "assets/images/p10.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
        
            {
        "image": "assets/images/p11.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
            {
        "image": "assets/images/p12.png",
        "title": "Printed T-Shirt",
        "subtitle": "Minimal Two-Piece Co-Ord Set Featuring A Relaxed Shirt",
        "price": "₹1249"
            },
          ],
        ),
        
        
        // Add other sections below
              ],
            ),
          ),
        ),
      //    const Align(
      //   alignment: Alignment.bottomCenter,
      //   child: HomeBottomNav(),
      // ),
      ],
      ),


      
    );
  }
}
