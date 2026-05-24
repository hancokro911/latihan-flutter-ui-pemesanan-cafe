import 'cart_item_model.dart';

class OrderModel {
  const OrderModel({
    required this.id,
    required this.items,
    required this.total,
    required this.paymentMethod,
    required this.customerName,
    required this.phone,
    required this.note,
    required this.createdAt,
  });

  final String id;
  final List<CartItemModel> items;
  final int total;
  final String paymentMethod;
  final String customerName;
  final String phone;
  final String note;
  final DateTime createdAt;
}
