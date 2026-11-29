// Slim home banner that opens tracking for the newest active order.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/features/order/models/order.dart';
import 'package:food_delivery_app/features/order/presentation/delivery_progress_page.dart';
import 'package:food_delivery_app/features/order/providers/orders_provider.dart';

class ActiveOrderBanner extends StatelessWidget {
  const ActiveOrderBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final activeOrders = context.select<OrdersProvider, List<Order>>(
      (provider) => provider.activeOrders,
    );
    if (activeOrders.isEmpty) return const SizedBox.shrink();

    final order = activeOrders.first;
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: AppCard(
        padding: AppSpacing.md,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => DeliveryProgressPage(order: order),
            ),
          );
        },
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '${order.shortId} · ${order.status.label}',
                    style: text.titleSmall?.copyWith(color: colors.primary),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    order.itemsSummary,
                    style: text.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text('Track', style: text.labelMedium),
          ],
        ),
      ),
    );
  }
}
