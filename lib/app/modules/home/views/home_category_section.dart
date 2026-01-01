import 'package:ecommerce_app/app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class HomeCategorySection extends StatelessWidget {
  final VoidCallback? onWomenTap;
  final VoidCallback? onMenTap;
  final VoidCallback? onEveryoneTap;
  final VoidCallback? onViewAllTap;

  const HomeCategorySection({
    super.key,
    this.onWomenTap,
    this.onMenTap,
    this.onEveryoneTap,
    this.onViewAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CategoryItem(
            title: "Women",
            image: "assets/images/women.png",
            onTap: onWomenTap,
          ),

          _CategoryItem(
            title: "Men",
            image: "assets/images/men.png",
            onTap: onMenTap,
          ),

          _CategoryItem(
            title: "For\nEveryone",
            image: "assets/images/foreveryone.png",
            onTap: onEveryoneTap,
          ),

          _CategoryItemIcon(
            title: "View\nAll",
            icon: Icons.dashboard_rounded,
            onTap: onViewAllTap,
          ),
        ],
      ),
    );
  }
}
class _CategoryItem extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback? onTap;

  const _CategoryItem({
    required this.title,
    required this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          // ICON / IMAGE
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryItemIcon extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onTap;
 


  const _CategoryItemIcon({
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          // ICON in circle
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 32,
                   color: AppColors.oliveGreen,

            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
