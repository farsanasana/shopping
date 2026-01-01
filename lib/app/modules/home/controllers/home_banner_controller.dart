import 'package:get/get.dart';

class HomeBannerController extends GetxController {
  RxInt currentIndex = 0.obs;

  final List<String> bannerImages = [
    "assets/images/home_banner.png",
    "assets/images/home_banner2.png",
    "assets/images/home_banner3.png",
  ];
}
