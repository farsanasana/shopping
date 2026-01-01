import 'package:get/get.dart';

class ProductDetailController extends GetxController {
  // SELECTED SIZE
  var selectedSize = "M".obs;

  void selectSize(String size) {
    selectedSize.value = size;
  }

  // QUANTITY
  var quantity = 1.obs;

  void increaseQty() {
    quantity.value++;
  }

  void decreaseQty() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }
}
