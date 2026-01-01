import 'package:get/get.dart';

class BottomNavController extends GetxController {
  var selectedIndex = 0.obs;

  var isLoggedIn = false.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
