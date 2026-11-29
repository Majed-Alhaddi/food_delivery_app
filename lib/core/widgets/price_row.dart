// One row of an order summary.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';

class PriceRow extends StatelessWidget {
  const PriceRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              label,
              style: emphasized
                  ? text.titleMedium
                  : text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
          Text(
            value,
            style: emphasized ? text.titleLarge : text.titleSmall,
          ),
        ],
      ),
    );
  }
}
