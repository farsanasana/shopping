import 'package:ecommerce_app/app/modules/category/model/product_model.dart';
import 'package:get/get.dart';

class MenController extends GetxController {
  final bestSellers = <Product>[].obs;
  final trending = <Product>[].obs;
  final featured = <Product>[].obs;
  RxInt selectedCategoryIndex = 0.obs;

  final isLoading = false.obs;

  final dummyBestSellers = const <Product>[
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_best_1.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_best_2.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_best_3.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_best_4.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_best_5.png'),
    Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_best_6.png'),

  ];

  final dummyTrending = const <Product>[
    Product(title: 'TRENDING LOOK', price: '₹1249', image: 'assets/images/dummy/women_trending_1.png'),
    Product(title: 'TRENDING LOOK', price: '₹1249', image: 'assets/images/dummy/women_trending_2.png'),
      Product(title: 'TRENDING LOOK', price: '₹1249', image: 'assets/images/dummy/women_trending_3.png'),

  ];

  final dummyFeatured = const <Product>[
    Product(title: 'FEATURED SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_featured_1.png'),
    Product(title: 'FEATURED SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_featured_2.png'),
    Product(title: 'FEATURED SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_featured_3.png'),
    Product(title: 'FEATURED SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_featured_4.png'),
    Product(title: 'FEATURED SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_featured_5.png'),
    Product(title: 'FEATURED SHIRT', price: '₹1249', image: 'assets/images/dummy/men category/men_featured_6.png'),

  ];

  @override
  void onInit() {
    super.onInit();
    fetchMenData();
  }

  Future<void> fetchMenData() async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 1));

      bestSellers.clear();
      trending.clear();
      featured.clear();
    } catch (e) {
      // handle error
    } finally {
      isLoading.value = false;
    }
  }
}