import 'package:get/get.dart';

import '../modules/cart/controllers/cart_controller.dart';
import '../modules/history/controllers/history_controller.dart';
import '../modules/home/controllers/home_controller.dart';
import '../modules/login/controllers/login_controller.dart';
import '../modules/menu/controllers/menu_controller.dart';
import '../modules/profile/controllers/profile_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LoginController(), permanent: true);
    Get.put(CafeMenuController(), permanent: true);
    Get.put(CartController(), permanent: true);
    Get.put(HistoryController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
  }
}
