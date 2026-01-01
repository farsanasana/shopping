import 'package:ecommerce_app/app/modules/category/controller/women_controller.dart';
import 'package:get/get.dart';

class WomenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WomenController>(() => WomenController());
  }
}
