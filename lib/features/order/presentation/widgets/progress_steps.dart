// Three-step delivery timeline driven by the order's computed status.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/features/order/models/order.dart';

class ProgressSteps extends StatelessWidget {
  const ProgressSteps({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      children: List<Widget>.generate(OrderStatus.values.length, (index) {
        final done = index <= status.index;
        final labelStyle = done
            ? text.labelMedium?.copyWith(color: colors.primary)
            : text.labelMedium?.copyWith(color: colors.onSurfaceVariant);

        return Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                height: AppSpacing.dragHandleHeight,
                margin: const EdgeInsets.only(right: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: done ? colors.primary : colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppRadius.small),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                OrderStatus.values[index].label,
                style: labelStyle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }),
    );
  }
}
