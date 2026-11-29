// Selectable add-on tile with a clear chosen state.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';

class AddonTile extends StatelessWidget {
  const AddonTile({
    super.key,
    required this.addon,
    required this.selected,
    required this.onChanged,
  });

  final FoodAddon addon;
  final bool selected;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Material(
        color: selected ? colors.primaryContainer : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.medium),
        child: InkWell(
          onTap: () => onChanged(!selected),
          borderRadius: BorderRadius.circular(AppRadius.medium),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: selected ? colors.primary : colors.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(addon.name, style: text.titleSmall),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        Formatters.price(addon.price),
                        style: text.bodySmall?.copyWith(color: colors.primary),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  Icon(Icons.check, color: colors.primary, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
