import 'package:ecommerce_app/app/modules/category/controller/everyone_controller.dart';
import 'package:get/get.dart';

class EveryoneBinding extends Bindings {
@override
void dependencies() {
Get.lazyPut<EveryoneController>(() => EveryoneController());
}
}