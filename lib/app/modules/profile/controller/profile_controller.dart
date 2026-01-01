import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/services/api_service.dart';
import '../../../core/constants/app_urls.dart';

class ProfileController extends GetxController {
  final isLoading = false.obs;

  final name = ''.obs;
  final email = ''.obs;
  final phone = ''.obs;
  final memberSince = ''.obs;
  final image = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      final response = await ApiService.get(
        AppUrls.profileUrl,
        token!,
      );

      if (response['success'] == true) {
        final data = response['data'];
        name.value = data['name'];
        email.value = data['email'];
        phone.value = data['phone'];
        memberSince.value = data['member_since'];
        image.value = data['image'];
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
