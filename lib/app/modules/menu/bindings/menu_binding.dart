import 'package:get/get.dart';

import '../controllers/menu_controller.dart';

class MenuBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CafeMenuController>()) {
      Get.lazyPut<CafeMenuController>(() => CafeMenuController(), fenix: true);
    }
  }
}
