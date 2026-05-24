import 'menu_item_model.dart';

class CartItemModel {
  CartItemModel({required this.menu, this.quantity = 1});

  final MenuItemModel menu;
  int quantity;

  int get total => menu.price * quantity;
}
