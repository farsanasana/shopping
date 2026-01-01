import 'package:ecommerce_app/app/modules/auth/controller/forget_controller.dart';
import 'package:get/get.dart';


class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
  }
}
