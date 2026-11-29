// Horizontal filter row: Favorites, All plus every FoodCategory.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/category_chip.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.favoritesOnly,
    required this.onChanged,
    required this.onFavoritesChanged,
  });

  final FoodCategory? selected;
  final bool favoritesOnly;
  final ValueChanged<FoodCategory?> onChanged;
  final ValueChanged<bool> onFavoritesChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSpacing.minTapTarget + AppSpacing.sm,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        itemCount: FoodCategory.values.length + 2,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CategoryChip(
              label: 'Favorites',
              selected: favoritesOnly,
              onTap: () => onFavoritesChanged(!favoritesOnly),
            );
          }
          if (index == 1) {
            return CategoryChip(
              label: AppStrings.all,
              selected: selected == null && !favoritesOnly,
              onTap: () {
                onFavoritesChanged(false);
                onChanged(null);
              },
            );
          }
          final category = FoodCategory.values[index - 2];
          return CategoryChip(
            label: category.label,
            selected: selected == category && !favoritesOnly,
            onTap: () {
              onFavoritesChanged(false);
              onChanged(category);
            },
          );
        },
      ),
    );
  }
}
