// Horizontal category row: All plus every FoodCategory.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/category_chip.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final FoodCategory? selected;
  final ValueChanged<FoodCategory?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSpacing.minTapTarget + AppSpacing.sm,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        itemCount: FoodCategory.values.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CategoryChip(
              label: AppStrings.all,
              selected: selected == null,
              onTap: () => onChanged(null),
            );
          }
          final category = FoodCategory.values[index - 1];
          return CategoryChip(
            label: category.label,
            selected: selected == category,
            onTap: () => onChanged(category),
          );
        },
      ),
    );
  }
}
