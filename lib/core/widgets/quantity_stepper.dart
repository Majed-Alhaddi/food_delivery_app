// Compact add/remove control with full-size tap targets.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: AppSpacing.minTapTarget,
            height: AppSpacing.minTapTarget,
            child: IconButton(
              tooltip: 'Remove one',
              onPressed: onDecrement,
              icon: Icon(Icons.remove, color: colors.primary, size: 20),
            ),
          ),
          SizedBox(
            width: AppSpacing.xl + AppSpacing.xs,
            child: Text(
              '$quantity',
              style: text.labelLarge,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            width: AppSpacing.minTapTarget,
            height: AppSpacing.minTapTarget,
            child: IconButton(
              tooltip: 'Add one',
              onPressed: onIncrement,
              icon: Icon(Icons.add, color: colors.primary, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
