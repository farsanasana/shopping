import 'package:flutter/material.dart';

class HomeFeaturedSection extends StatelessWidget {
  final VoidCallback? onViewAll;
  final List<Map<String, String>> products;

  const HomeFeaturedSection({
    super.key,
    this.onViewAll,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    const oliveGreen = Color(0xFF7A8F3A);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER --------------------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "FEATURED PRODUCTS",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              GestureDetector(
                onTap: onViewAll,
                child: Text(
                  "View All",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: oliveGreen,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // GRID -----------------------
         GridView.builder(
  physics: const NeverScrollableScrollPhysics(),
  shrinkWrap: true,
  itemCount: products.length,
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 18,
    mainAxisSpacing: 18,
    mainAxisExtent: 340, // ✅ FIXED

    // ⭐ THIS IS THE KEY FIX
    
  ),
  itemBuilder: (context, index) {
    final item = products[index];
    return _ProductCard(
      image: item["image"]!,
      title: item["title"]!,
      subtitle: item["subtitle"]!,
      price: item["price"]!,
    );
  },
),

        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PRODUCT CARD  (Matches Screenshot EXACTLY)
// ---------------------------------------------------------------------------
class _ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String price;

  const _ProductCard({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    const oliveGreen = Color(0xFF7A8F3A);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    // IMAGE
    Stack(
      children: [
        AspectRatio(
          aspectRatio: 3 / 4,
          child: ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.asset(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),

        Positioned(
          right: 8,
          top: 8,
          child: Container(
            height: 30,
            width: 30,
            decoration: const BoxDecoration(
              color: Colors.white70,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border,
              size: 18,
            ),
          ),
        ),
      ],
    ),

    // 🔥 FLEXIBLE TEXT AREA
    Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  color: Colors.grey.shade600,
                  height: 1.3,
                ),
              ),
            ],
          ),
    
          // PRICE ROW STAYS AT BOTTOM
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: oliveGreen,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  price,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: oliveGreen, width: 1.5),
                ),
                child: Icon(
                  Icons.shopping_bag_outlined,
                  size: 18,
                  color: oliveGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ],
),

    );
  }
}
