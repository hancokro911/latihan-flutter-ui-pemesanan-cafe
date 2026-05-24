import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/menu_item_model.dart';

class CafeMenuController extends GetxController {
  final searchQuery = ''.obs;
  final selectedCategory = 'All'.obs;

  final menus = const <MenuItemModel>[
    MenuItemModel(
      id: 1,
      name: 'Coffee Latte',
      price: 28000,
      category: 'Drink',
      description:
          'Espresso lembut dengan steamed milk dan foam tipis yang creamy.',
      icon: Icons.local_cafe_rounded,
      rating: 4.8,
    ),
    MenuItemModel(
      id: 2,
      name: 'Americano',
      price: 22000,
      category: 'Drink',
      description: 'Espresso klasik dengan air panas, ringan, bold, dan clean.',
      icon: Icons.coffee_rounded,
      rating: 4.6,
    ),
    MenuItemModel(
      id: 3,
      name: 'Matcha Latte',
      price: 30000,
      category: 'Drink',
      description:
          'Matcha Jepang, susu creamy, dan sedikit manis untuk afternoon boost.',
      icon: Icons.emoji_food_beverage_rounded,
      rating: 4.7,
    ),
    MenuItemModel(
      id: 4,
      name: 'Croissant',
      price: 26000,
      category: 'Food',
      description:
          'Croissant butter berlapis, renyah di luar dan lembut di dalam.',
      icon: Icons.bakery_dining_rounded,
      rating: 4.8,
    ),
    MenuItemModel(
      id: 5,
      name: 'Burger',
      price: 42000,
      category: 'Food',
      description:
          'Burger juicy dengan patty tebal, keju, sayur segar, dan saus cafe.',
      icon: Icons.lunch_dining_rounded,
      rating: 4.9,
    ),
    MenuItemModel(
      id: 6,
      name: 'French Fries',
      price: 24000,
      category: 'Snack',
      description:
          'Kentang goreng golden crispy dengan taburan seasoning gurih.',
      icon: Icons.fastfood_rounded,
      rating: 4.5,
    ),
  ].obs;

  List<String> get categories => const ['All', 'Drink', 'Food', 'Snack'];

  List<MenuItemModel> get filteredMenus {
    final query = searchQuery.value.toLowerCase().trim();
    return menus.where((menu) {
      final matchCategory =
          selectedCategory.value == 'All' ||
          menu.category == selectedCategory.value;
      final matchSearch =
          query.isEmpty ||
          menu.name.toLowerCase().contains(query) ||
          menu.category.toLowerCase().contains(query);
      return matchCategory && matchSearch;
    }).toList();
  }

  MenuItemModel findById(int id) {
    return menus.firstWhere((menu) => menu.id == id, orElse: () => menus.first);
  }
}
