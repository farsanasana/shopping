import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _goToNext();
  }

  void _goToNext() async {
      print("Splash running...");
    await Future.delayed(const Duration(seconds: 2));
     print("Going to home...");
    Get.offAllNamed('/home'); // Navigates to Home
  }
}
