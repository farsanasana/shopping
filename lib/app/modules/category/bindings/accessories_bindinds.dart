import 'package:ecommerce_app/app/modules/category/controller/accessories_controller.dart';
import 'package:get/get.dart';

class AccessoriesBinding extends Bindings {
@override
void dependencies() {
Get.lazyPut<AccessoriesController>(() => AccessoriesController());
}
}