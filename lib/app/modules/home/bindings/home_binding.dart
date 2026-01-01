import 'package:ecommerce_app/app/modules/home/controllers/bottom_nav_controller.dart';
import 'package:ecommerce_app/app/modules/home/controllers/home_banner_controller.dart';
import 'package:ecommerce_app/app/modules/home/controllers/home_controller.dart';
import 'package:get/get.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut<HomeBannerController>(() => HomeBannerController());

  }
}
