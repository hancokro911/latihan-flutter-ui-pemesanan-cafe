import 'package:get/get.dart';

import '../../../data/models/cart_item_model.dart';
import '../../../data/models/menu_item_model.dart';

class CartController extends GetxController {
  final items = <CartItemModel>[].obs;

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
  int get subtotal => items.fold(0, (sum, item) => sum + item.total);

  void addToCart(MenuItemModel menu) {
    final index = items.indexWhere((item) => item.menu.id == menu.id);
    if (index >= 0) {
      items[index].quantity++;
      items.refresh();
    } else {
      items.add(CartItemModel(menu: menu));
    }

    Get.snackbar(
      'Ditambahkan',
      '${menu.name} masuk ke cart.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void increment(CartItemModel item) {
    item.quantity++;
    items.refresh();
  }

  void decrement(CartItemModel item) {
    if (item.quantity <= 1) {
      items.remove(item);
      return;
    }
    item.quantity--;
    items.refresh();
  }

  void remove(CartItemModel item) {
    items.remove(item);
  }

  void clearCart() {
    items.clear();
  }
}
