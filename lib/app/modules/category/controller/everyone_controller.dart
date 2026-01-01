import 'package:get/get.dart';
import 'package:ecommerce_app/app/modules/category/model/product_model.dart';


class EveryoneController extends GetxController {
final bestSellers = <Product>[].obs;
final trending = <Product>[].obs;
final featured = <Product>[].obs;
RxInt selectedCategoryIndex = 0.obs;


final isLoading = false.obs;


// Dummy BEST SELLERS
final dummyBestSellers = const <Product>[
Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/everyone/best_1.png'),
Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/everyone/best_2.png'),
Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/everyone/best_3.png'),
Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/everyone/best_4.png'),
Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/everyone/best_5.png'),
Product(title: 'PRINTED T-SHIRT', price: '₹1249', image: 'assets/images/dummy/everyone/best_6.png'),
];


// Dummy TRENDING
final dummyTrending = const <Product>[
Product(title: 'TRENDING LOOK', price: '₹1349', image: 'assets/images/dummy/everyone/trending_1.png'),
Product(title: 'TRENDING LOOK', price: '₹1349', image: 'assets/images/dummy/everyone/trending_2.png'),
Product(title: 'TRENDING LOOK', price: '₹1349', image: 'assets/images/dummy/everyone/trending_3.png'),
];


// Dummy FEATURED
final dummyFeatured = const <Product>[
Product(title: 'FEATURED PRODUCT', price: '₹1299', image: 'assets/images/dummy/everyone/featured_1.png'),
Product(title: 'FEATURED PRODUCT', price: '₹1299', image: 'assets/images/dummy/everyone/featured_2.png'),
Product(title: 'FEATURED PRODUCT', price: '₹1299', image: 'assets/images/dummy/everyone/featured_3.png'),
Product(title: 'FEATURED PRODUCT', price: '₹1299', image: 'assets/images/dummy/everyone/featured_4.png'),
Product(title: 'FEATURED PRODUCT', price: '₹1299', image: 'assets/images/dummy/everyone/featured_5.png'),
Product(title: 'FEATURED PRODUCT', price: '₹1299', image: 'assets/images/dummy/everyone/featured_6.png'),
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