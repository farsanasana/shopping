import 'package:get/get.dart';

class HomeController extends GetxController {
 
 
  // LOCATION
  final currentLocation = "Palazhi, Kozhikode".obs;

  // NOTIFICATION COUNT (optional)
  final notificationCount = 0.obs;

  // CART COUNT (optional)
  final cartCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: Load API data later when we add sections
  }

  // Change Location
  void updateLocation(String newLocation) {
    currentLocation.value = newLocation;
  }

  // Notification tap
  void openNotifications() {
    print("Open Notifications");
  }

  // Cart tap
  void openCart() {
    print("Open Cart");
  }
  
}
