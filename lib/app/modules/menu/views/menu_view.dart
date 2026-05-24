import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/menu_card.dart';
import '../controllers/menu_controller.dart';

class MenuView extends GetView<CafeMenuController> {
  const MenuView({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        children: [
          TextField(
            onChanged: (value) => controller.searchQuery.value = value,
            decoration: const InputDecoration(
              hintText: 'Cari coffee, burger, snack...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 42,
            child: Obx(() {
              final selectedCategory = controller.selectedCategory.value;
              final categories = controller.categories;

              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final selected = selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) =>
                        controller.selectedCategory.value = category,
                    selectedColor: AppTheme.espresso,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppTheme.espresso,
                      fontWeight: FontWeight.w700,
                    ),
                    side: BorderSide(
                      color: AppTheme.coffee.withValues(alpha: 0.16),
                    ),
                  );
                },
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemCount: categories.length,
              );
            }),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() {
              final menus = controller.filteredMenus;
              if (menus.isEmpty) {
                return const Center(child: Text('Menu tidak ditemukan.'));
              }

              return GridView.builder(
                itemCount: menus.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220,
                  mainAxisExtent: 272,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) => MenuCard(menu: menus[index]),
              );
            }),
          ),
        ],
      ),
    );

    if (!showAppBar) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
      body: content,
    );
  }
}
