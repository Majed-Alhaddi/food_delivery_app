// Vertical menu card with a large rounded photo and favorite toggle.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';

class FoodCard extends StatelessWidget {
  const FoodCard({
    super.key,
    required this.food,
    required this.onTap,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  final Food food;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return AppCard(
      padding: AppSpacing.md,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          NetworkImageBox(
            imageUrl: food.imageUrl,
            semanticLabel: food.name,
            aspectRatio: 1.75,
            radius: AppRadius.medium,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(food.name, style: text.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            food.description,
            style: text.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  Formatters.price(food.price),
                  style: text.labelLarge?.copyWith(color: colors.primary),
                ),
              ),
              OutlinedButton(
                onPressed: onToggleFavorite,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(
                    AppSpacing.minTapTarget,
                    AppSpacing.minTapTarget,
                  ),
                  side: BorderSide(
                    color: isFavorite ? colors.primary : colors.outlineVariant,
                  ),
                ),
                child: Text(
                  isFavorite ? 'Saved' : 'Save',
                  style: text.labelMedium?.copyWith(
                    color: isFavorite
                        ? colors.primary
                        : colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
