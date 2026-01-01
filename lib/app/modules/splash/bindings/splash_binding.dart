import 'package:get/get.dart';
import 'package:ecommerce_app/app/modules/splash/controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    print("SPLASH BINDING LOADED");
    // Get.lazyPut<SplashController>(() => SplashController());
    Get.put(SplashController());
  }
}
