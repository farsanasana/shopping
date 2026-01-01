import 'package:flutter/material.dart';

class HomeMiddleBanner extends StatelessWidget {
  final VoidCallback? onTap;

  const HomeMiddleBanner({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140,
        decoration: BoxDecoration(
        
          image: const DecorationImage(
            image: AssetImage("assets/images/middle_banner.png"), // 👈 change to your image
            fit: BoxFit.fill,
          ),
        ),
       
      ),
    );
  }
}
