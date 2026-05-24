import 'package:get/get.dart';

import '../../login/controllers/login_controller.dart';

class ProfileController extends GetxController {
  final loginController = Get.find<LoginController>();

  void confirmLogout() {
    Get.defaultDialog(
      title: 'Logout',
      middleText: 'Keluar dari Cafe Order App?',
      textCancel: 'Batal',
      textConfirm: 'Logout',
      onConfirm: loginController.logout,
    );
  }
}
