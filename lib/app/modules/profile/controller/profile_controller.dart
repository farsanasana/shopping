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

    name.value = prefs.getString('name') ?? '';
    email.value = prefs.getString('email') ?? '';

    phone.value = '';
    memberSince.value = '';
    image.value = ''; // backend does not provide avatar

  } catch (e) {
    Get.snackbar("Error", e.toString());
  } finally {
    isLoading.value = false;
  }
}



}
