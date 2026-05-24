import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/price_text.dart';
import '../controllers/history_controller.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final content = Obx(() {
      if (controller.orders.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('Belum ada riwayat pesanan.'),
          ),
        );
      }

      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: controller.orders.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final order = controller.orders[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          order.id,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                      ),
                      Chip(label: Text(order.paymentMethod)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    order.items
                        .map((item) => '${item.quantity}x ${item.menu.name}')
                        .join(', '),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}',
                        ),
                      ),
                      PriceText(order.total),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    });

    if (!showAppBar) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: content,
    );
  }
}
