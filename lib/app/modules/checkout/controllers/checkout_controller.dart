import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/cart_item_model.dart';
import '../../../data/models/order_model.dart';
import '../../../routes/app_pages.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../history/controllers/history_controller.dart';
import '../../home/controllers/home_controller.dart';

class CheckoutController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final noteController = TextEditingController();
  final paymentMethod = 'Cash'.obs;

  final paymentMethods = const ['Cash', 'QRIS', 'Transfer'];

  final cartController = Get.find<CartController>();
  final historyController = Get.find<HistoryController>();

  void submitOrder() {
    if (cartController.items.isEmpty) {
      Get.snackbar(
        'Cart kosong',
        'Tambahkan menu sebelum checkout.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      Get.snackbar(
        'Form belum lengkap',
        'Nama dan nomor WhatsApp wajib diisi.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final copiedItems = cartController.items
        .map((item) => CartItemModel(menu: item.menu, quantity: item.quantity))
        .toList();

    final order = OrderModel(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      items: copiedItems,
      total: cartController.subtotal,
      paymentMethod: paymentMethod.value,
      customerName: nameController.text.trim(),
      phone: phoneController.text.trim(),
      note: noteController.text.trim(),
      createdAt: DateTime.now(),
    );

    historyController.addOrder(order);
    cartController.clearCart();
    Get.find<HomeController>().changeTab(3);

    Get.defaultDialog(
      title: 'Pesanan berhasil',
      middleText:
          'Pesanan kamu masuk ke riwayat dengan pembayaran ${paymentMethod.value}.',
      textConfirm: 'Lihat Riwayat',
      onConfirm: () => Get.offAllNamed(Routes.home),
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    noteController.dispose();
    super.onClose();
  }
}
