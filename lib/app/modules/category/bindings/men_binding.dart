import 'package:ecommerce_app/app/modules/category/controller/men_controller.dart';
import 'package:get/get.dart';

class MenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MenController>(() => MenController());
  }
}