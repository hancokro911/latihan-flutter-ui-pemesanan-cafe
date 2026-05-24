import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/menu_card.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/views/cart_view.dart';
import '../../history/controllers/history_controller.dart';
import '../../history/views/history_view.dart';
import '../../menu/controllers/menu_controller.dart';
import '../../menu/views/menu_view.dart';
import '../../profile/views/profile_view.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final pages = const [
      _DashboardView(),
      MenuView(showAppBar: false),
      CartView(showAppBar: false),
      HistoryView(showAppBar: false),
      ProfileView(showAppBar: false),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            [
              'Daily Brew',
              'Menu',
              'Cart',
              'History',
              'Profile',
            ][controller.selectedIndex.value],
          ),
        ),
        actions: [
          Obx(
            () => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Badge(
                isLabelVisible: cartController.totalItems > 0,
                label: Text('${cartController.totalItems}'),
                child: IconButton(
                  tooltip: 'Cart',
                  onPressed: () => controller.changeTab(2),
                  icon: const Icon(Icons.shopping_bag_rounded),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Obx(() => pages[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: controller.changeTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.restaurant_menu_outlined),
              selectedIcon: Icon(Icons.restaurant_menu_rounded),
              label: 'Menu',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_bag_outlined),
              selectedIcon: Icon(Icons.shopping_bag_rounded),
              label: 'Cart',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded),
              label: 'History',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    final menuController = Get.find<CafeMenuController>();
    final historyController = Get.find<HistoryController>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppTheme.espresso,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'Promo hari ini',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Buy 2 Coffee Latte, get Croissant 30% off',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Mulai pagi dengan kopi hangat dan pastry fresh dari oven.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.82),
                ),
              ),
              const SizedBox(height: 18),
              FilledButton.tonalIcon(
                onPressed: () => homeController.changeTab(1),
                icon: const Icon(Icons.local_cafe_rounded),
                label: const Text('Pesan Sekarang'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Obx(
          () => Row(
            children: [
              Expanded(
                child: _SummaryTile(
                  title: 'Menu',
                  value: '${menuController.menus.length}',
                  icon: Icons.restaurant_menu_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SummaryTile(
                  title: 'Orders',
                  value: '${historyController.orders.length}',
                  icon: Icons.receipt_long_rounded,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Text(
                'Popular Menu',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
            TextButton(
              onPressed: () => homeController.changeTab(1),
              child: const Text('Lihat semua'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 272,
          child: Obx(
            () => ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: menuController.menus.take(4).length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final menu = menuController.menus[index];
                return SizedBox(width: 210, child: MenuCard(menu: menu));
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: AppTheme.linen,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppTheme.espresso),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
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
