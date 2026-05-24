import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/menu_item_model.dart';
import '../../../modules/cart/controllers/cart_controller.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/price_text.dart';

class DetailMenuView extends StatelessWidget {
  const DetailMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final argument = Get.arguments;
    final menu = argument is MenuItemModel
        ? argument
        : const MenuItemModel(
            id: 0,
            name: 'Coffee Latte',
            price: 28000,
            category: 'Drink',
            description: 'Espresso lembut dengan susu creamy.',
            icon: Icons.local_cafe_rounded,
            rating: 4.8,
          );
    final cartController = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(title: Text(menu.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.linen,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(menu.icon, size: 112, color: AppTheme.espresso),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: Text(
                    menu.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const Icon(Icons.star_rounded, color: Colors.amber),
                Text(menu.rating.toStringAsFixed(1)),
              ],
            ),
            const SizedBox(height: 8),
            Chip(
              label: Text(menu.category),
              avatar: const Icon(Icons.restaurant_menu_rounded, size: 18),
            ),
            const SizedBox(height: 16),
            Text(
              menu.description,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: PriceText(
                      menu.price,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w900),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => cartController.addToCart(menu),
                    icon: const Icon(Icons.add_shopping_cart_rounded),
                    label: const Text('Tambah'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
