// Active order summary with the shared step progress and cancel action.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/features/order/models/order.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/progress_steps.dart';

class ActiveOrderCard extends StatelessWidget {
  const ActiveOrderCard({
    super.key,
    required this.order,
    required this.onOpen,
    required this.onCancel,
  });

  final Order order;
  final VoidCallback onOpen;
  final VoidCallback onCancel;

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
              Expanded(
                child: Text(
                  '${order.shortId} · ${order.status.label}',
                  style: text.titleMedium?.copyWith(color: colors.primary),
                ),
              ),
              Text(
                'Placed ${Formatters.time(order.placedAt)}',
                style: text.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            order.itemsSummary,
            style: text.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.lg),
          ProgressSteps(status: order.status),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  Formatters.price(order.total),
                  style: text.titleLarge?.copyWith(color: colors.primary),
                ),
              ),
              if (order.status == OrderStatus.preparing)
                TextButton(onPressed: onCancel, child: const Text('Cancel')),
              TextButton(onPressed: onOpen, child: const Text('Track')),
            ],
          ),
        ],
      ),
    );
  }
}
