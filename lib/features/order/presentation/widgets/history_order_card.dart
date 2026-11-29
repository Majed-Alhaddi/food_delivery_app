// Delivered order summary with a reorder shortcut.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/features/order/models/order.dart';

class HistoryOrderCard extends StatelessWidget {
  const HistoryOrderCard({
    super.key,
    required this.order,
    required this.onOpen,
    required this.onReorder,
  });

  final Order order;
  final VoidCallback onOpen;
  final VoidCallback onReorder;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return AppCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(order.shortId, style: text.titleMedium)),
              Text(
                OrderStatus.delivered.label,
                style: text.labelMedium?.copyWith(color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(Formatters.date(order.placedAt), style: text.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          Text(
            order.itemsSummary,
            style: text.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  Formatters.price(order.total),
                  style: text.titleLarge?.copyWith(color: colors.primary),
                ),
              ),
              TextButton(onPressed: onOpen, child: const Text('Details')),
              TextButton(onPressed: onReorder, child: const Text('Reorder')),
            ],
          ),
        ],
      ),
    );
  }
}
