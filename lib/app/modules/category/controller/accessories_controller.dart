import 'package:ecommerce_app/app/modules/category/model/product_model.dart';
import 'package:get/get.dart';

class AccessoriesController extends GetxController {
  final bestSellers = <Product>[].obs;
  final trending = <Product>[].obs;
  final featured = <Product>[].obs;
  RxInt selectedCategoryIndex = 0.obs;

  final isLoading = false.obs;

  final dummyBestSellers = const <Product>[
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/accessories/best_1.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/accessories/best_2.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/accessories/best_3.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/accessories/best_4.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/accessories/best_5.png'),
      Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/accessories/best_6.png'),
  ];

  final dummyTrending = const <Product>[
    Product(title: 'TRENDING ACCESSORY', price: '₹899', image: 'assets/images/dummy/accessories/trending_1.png'),
    Product(title: 'TRENDING ACCESSORY', price: '₹899', image: 'assets/images/dummy/accessories/trending_2.png'),
    Product(title: 'TRENDING ACCESSORY', price: '₹899', image: 'assets/images/dummy/accessories/trending_3.png'),
  ];

  final dummyFeatured = const <Product>[
    Product(title: 'FEATURED ACCESSORY', price: '₹999', image: 'assets/images/dummy/accessories/featured_1.png'),
    Product(title: 'FEATURED ACCESSORY', price: '₹999', image: 'assets/images/dummy/accessories/featured_2.png'),
    Product(title: 'FEATURED ACCESSORY', price: '₹999', image: 'assets/images/dummy/accessories/featured_3.png'),
    Product(title: 'FEATURED ACCESSORY', price: '₹999', image: 'assets/images/dummy/accessories/featured_5.png'),
  Product(title: 'FEATURED ACCESSORY', price: '₹999', image: 'assets/images/dummy/accessories/featured_6.png'),
 
  ];

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    bestSellers.clear();
    trending.clear();
    featured.clear();
    isLoading.value = false;
  }
}