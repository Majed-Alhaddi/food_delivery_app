// Horizontal popular-dish card used on the home screen.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';

class FeaturedCard extends StatelessWidget {
  const FeaturedCard({
    super.key,
    required this.food,
    required this.onTap,
    required this.width,
  });

  final Food food;
  final VoidCallback onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return SizedBox(
      width: width,
      child: Material(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.large),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.large),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                NetworkImageBox(
                  imageUrl: food.imageUrl,
                  semanticLabel: food.name,
                  aspectRatio: 1.5,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  food.name,
                  style: text.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '\$${food.price.toStringAsFixed(2)}',
                  style: text.labelLarge?.copyWith(color: colors.primary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
