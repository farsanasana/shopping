import 'package:get/get.dart';

class CategoryController extends GetxController {
  var categories = [
    {
    
      "image": "assets/images/dummy/new arrivals/newA_banner.png"
    },
    {
     
      "image": "assets/images/dummy/men category/men_top_banner.png"
    },
    {

      "image": "assets/images/dummy/women_top_banner.png"
    },
    {

      "image": "assets/images/dummy/everyone/everyone_banner.png"
    },
    {
 
      "image": "assets/images/dummy/accessories/accessories_banner.png"
    },
  ].obs;

  var subCategories = [
    {"title": "T-SHIRT", "image": "assets/images/sub/tshirt.png"},
    {"title": "FORMALS", "image": "assets/images/sub/formals.png"},
    {"title": "MATCHING", "image": "assets/images/sub/matching.png"},
    {"title": "HOODIES", "image": "assets/images/sub/hoodies.png"},
  ].obs;
}
