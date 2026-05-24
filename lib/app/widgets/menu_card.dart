import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/models/menu_item_model.dart';
import '../modules/cart/controllers/cart_controller.dart';
import '../routes/app_pages.dart';
import '../theme/app_theme.dart';
import 'price_text.dart';

class MenuCard extends StatelessWidget {
  const MenuCard({required this.menu, super.key});

  final MenuItemModel menu;

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Get.toNamed(Routes.detailMenu, arguments: menu),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppTheme.linen,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(menu.icon, size: 48, color: AppTheme.espresso),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      menu.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const Icon(Icons.star_rounded, size: 18, color: Colors.amber),
                  Text(
                    menu.rating.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                menu.category,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.coffee,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: PriceText(menu.price)),
                  IconButton.filled(
                    tooltip: 'Tambah ke cart',
                    onPressed: () => cartController.addToCart(menu),
                    icon: const Icon(Icons.add_shopping_cart_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
