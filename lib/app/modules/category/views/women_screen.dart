import 'package:ecommerce_app/app/core/constants/app_colors.dart';
import 'package:ecommerce_app/app/modules/category/controller/women_controller.dart';
import 'package:ecommerce_app/app/modules/category/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WomenScreen extends GetView<WomenController> {
  const WomenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Obx(
          () => controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context),
                      _buildCategoryChips(),
                      _buildSaleBanner(),
                      _buildSectionTitle('BEST SELLERS'),
                      _buildProductGrid(
                        controller.bestSellers.isEmpty
                            ? controller.dummyBestSellers
                            : controller.bestSellers,
                      ),
                      _buildSectionTitle('TRENDING'),
                      _buildTrendingCarousel(
                        controller.trending.isEmpty
                            ? controller.dummyTrending
                            : controller.trending,
                      ),
                      _buildSectionTitle('FEATURED PRODUCTS'),
                      _buildProductGrid(
                        controller.featured.isEmpty
                            ? controller.dummyFeatured
                            : controller.featured,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  // ====== TOP HEADER (title + search + filter) ======
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row with category name + filter icon
          Row(
            children: [
              //const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              IconButton(onPressed: (){
                Get.back();
              }, icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18),),
              
              const SizedBox(width: 4),
              const Text(
                'WOMEN',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              Container(
                height: 34,
                width: 34,
                decoration: BoxDecoration(
                  color: AppColors.oliveGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Search bar
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: const [
                Icon(Icons.search, size: 20, color: Colors.grey),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Search',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Top banner (use dummy banner image)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 3 / 1.3,
              child: Image.asset(
                'assets/images/dummy/women_top_banner.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ====== CATEGORY CHIPS (T-SHIRT, HOODIES etc.) ======
 Widget _buildCategoryChips() {
  final items = [
    'T-SHIRT',
    'HOODIES',
    'FORMALS',
    'SWEATERS',
    'JACKETS',
    'JEANS',
    'SHORTS',
    'GOWN',
  ];

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,  // 4 per row
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 80,  // adjust height of each chip
      ),
      itemBuilder: (context, index) {
        final bool isSelected = index == controller.selectedCategoryIndex.value;
        // ensure you create `RxInt selectedCategoryIndex = 0.obs;` in controller

        return GestureDetector(
          onTap: () {
            controller.selectedCategoryIndex.value = index;
            // maybe trigger filtering of products
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isSelected 
                      ? AppColors.oliveGreen.withOpacity(0.1) 
                      : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? AppColors.oliveGreen : Colors.grey.shade300,
                    width: 1,
                  ),
                  image: DecorationImage(
                    image: AssetImage('assets/images/dummy/cat_${index + 1}.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                items[index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.oliveGreen : Colors.grey.shade700,
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

  // ====== SALE BANNER ======
  Widget _buildSaleBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.oliveGreen,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Text(
                'SALE ENDS SOON!!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '01:59:29',
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ====== SECTION TITLE ======
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ====== PRODUCT GRID (BEST SELLERS, FEATURED) ======
  Widget _buildProductGrid(List<Product> list) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: list.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 250,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final p = list[index];
          return _ProductCard(product: p);
        },
      ),
    );
  }

  // ====== TRENDING CAROUSEL ======
  Widget _buildTrendingCarousel(List<Product> list) {
    return SizedBox(
      height: 260,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final p = list[index];
          return SizedBox(
            width: 190,
            child: _ProductCard(product: p),
          );
        },
      ),
    );
  }
}

// ====== SINGLE PRODUCT CARD (matches screenshot style) ======
class _ProductCard extends StatelessWidget {
  final Product product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Image takes remaining height safely
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(14)),
              child: SizedBox.expand(
                child: Image.asset(
                  product.image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // 🔹 Bottom content with fixed height
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 10).copyWith(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  product.price,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.oliveGreen,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 28,
                        decoration: BoxDecoration(
                          color: AppColors.oliveGreen,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'ADD TO CART',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

