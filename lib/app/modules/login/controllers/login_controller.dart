import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final username = ''.obs;
  final password = ''.obs;
  final isLoggedIn = false.obs;
  final displayName = 'Cafe Guest'.obs;
  final email = 'guest@dailybrew.test'.obs;

  void login() {
    if (username.value.trim().isEmpty || password.value.trim().isEmpty) {
      Get.snackbar(
        'Login belum lengkap',
        'Isi username dan password dulu.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    displayName.value = username.value.trim();
    email.value = '${username.value.trim().toLowerCase()}@dailybrew.test';
    isLoggedIn.value = true;
    Get.offAllNamed(Routes.home);
  }

  void logout() {
    isLoggedIn.value = false;
    username.value = '';
    password.value = '';
    Get.offAllNamed(Routes.login);
  }
}
