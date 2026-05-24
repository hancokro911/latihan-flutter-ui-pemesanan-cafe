import 'package:get/get.dart';

import '../../../data/models/order_model.dart';

class HistoryController extends GetxController {
  final orders = <OrderModel>[].obs;

  void addOrder(OrderModel order) {
    orders.insert(0, order);
  }
}
