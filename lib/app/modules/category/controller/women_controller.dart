import 'package:ecommerce_app/app/modules/category/model/product_model.dart';
import 'package:get/get.dart';

class WomenController extends GetxController {
  // API lists
  final bestSellers = <Product>[].obs;
  final trending = <Product>[].obs;
  final featured = <Product>[].obs;
  RxInt selectedCategoryIndex = 0.obs;


  final isLoading = false.obs;

  // 🔹 Dummy lists (use your cropped images here)
  final dummyBestSellers = const <Product>[
    Product(
      title: 'PRINTED T-SHIRT',
      price: '₹1299',
      image: 'assets/images/dummy/women_best_1.png',
    ),
    Product(
      title: 'PRINTED T-SHIRT',
      price: '₹1399',
      image: 'assets/images/dummy/women_best_2.png',
    ),
    Product(
      title: 'PRINTED T-SHIRT',
      price: '₹1549',
      image: 'assets/images/dummy/women_best_3.png',
    ),
    Product(
      title: 'PRINTED T-SHIRT',
      price: '₹1649',
      image: 'assets/images/dummy/women_best_4.png',
    ),
  ];

  final dummyTrending = const <Product>[
    Product(
      title: 'TRENDING LOOK',
      price: '₹1799',
      image: 'assets/images/dummy/women_trending_1.png',
    ),
    Product(
      title: 'TRENDING LOOK',
      price: '₹1899',
      image: 'assets/images/dummy/women_trending_2.png',
    ),
  ];

  final dummyFeatured = const <Product>[
    Product(
      title: 'FEATURED TOP',
      price: '₹1299',
      image: 'assets/images/dummy/women_featured_1.png',
    ),
    Product(
      title: 'FEATURED TOP',
      price: '₹1399',
      image: 'assets/images/dummy/women_featured_2.png',
    ),
    Product(
      title: 'FEATURED TOP',
      price: '₹1499',
      image: 'assets/images/dummy/women_featured_3.png',
    ),
    Product(
      title: 'FEATURED TOP',
      price: '₹1599',
      image: 'assets/images/dummy/women_featured_4.png',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    fetchWomenData();
  }

  Future<void> fetchWomenData() async {
    try {
      isLoading.value = true;

      // ⬇️ Call your API here
      // final response = await ApiService.getWomenData();

      // Example: if API returns empty, keep lists empty.
      // bestSellers.assignAll(response.bestSellers);
      // trending.assignAll(response.trending);
      // featured.assignAll(response.featured);

      // For now: simulate empty response
      await Future.delayed(const Duration(seconds: 1));
      bestSellers.clear();
      trending.clear();
      featured.clear();
    } catch (e) {
      // TODO: handle error if needed
    } finally {
      isLoading.value = false;
    }
  }
}
