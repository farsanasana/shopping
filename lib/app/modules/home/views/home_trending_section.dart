import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';

class HomeTrendingSection extends StatelessWidget {
  final VoidCallback? onViewAll;

  const HomeTrendingSection({super.key, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // HEADER ROW
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Trending",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: onViewAll,
                child: const Text(
                  "View All",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF7A8F3A), // Olive color
                  ),
                ),
              ),
            ],
          ),
        ),

        // HORIZONTAL LIST
        SizedBox(
          height: 220,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            children:  [
     

  _TrendingItem(
    image: "assets/images/tr1.png",
    brand: "Olive",
    title: "Cotton Shirt",
    price: "₹999",
    onTap: () {
      Get.toNamed('/product-details', arguments: {
        "image": "assets/images/tr1.png",
        "brand": "Olive",
        "title": "Cotton Shirt",
        "price": "₹999",
      });
    },
  ),
  _TrendingItem(
    image: "assets/images/tr2.png",
    brand: "Olive",
    title: "Casual Kurti",
    price: "₹1199",
    onTap: () {
      Get.toNamed('/product-details', arguments: {
        "image": "assets/images/tr2.png",
        "brand": "Olive",
        "title": "Casual Kurti",
        "price": "₹1199",
      });
    },
  ),
  _TrendingItem(
    image: "assets/images/tr3.png",
    brand: "Olive",
    title: "Printed Tee",
    price: "₹799",
    onTap: () {
      Get.toNamed('/product-details', arguments: {
        "image": "assets/images/tr3.png",
        "brand": "Olive",
        "title": "Printed Tee",
        "price": "₹799",
      });
    },
  ),

            ],
          ),
        ),
      ],
    );
  }
}
class _TrendingItem extends StatelessWidget {
  final String image;
  final String brand;
  final String title;
  final String price;
  final VoidCallback? onTap;

  const _TrendingItem({
    required this.image,
    required this.brand,
    required this.title,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                image,
                height: 150,
                width: 150,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              brand,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),

            Text(
              title,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),

            Text(
              price,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
