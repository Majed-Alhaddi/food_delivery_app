// Cart row: photo, add-on tags, quantity stepper and remove action.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/core/widgets/quantity_stepper.dart';
import 'package:food_delivery_app/features/cart/models/cart_item.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final cart = context.read<CartProvider>();

    return AppCard(
      padding: AppSpacing.md,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                width: AppSpacing.thumbnailSize,
                child: NetworkImageBox(
                  imageUrl: item.food.imageUrl,
                  semanticLabel: item.food.name,
                  aspectRatio: 1,
                  radius: AppRadius.medium,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(item.food.name, style: text.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${Formatters.price(item.unitPrice)} each',
                      style: text.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      Formatters.price(item.totalPrice),
                      style: text.labelLarge?.copyWith(color: colors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (item.selectedAddons.isNotEmpty) ...<Widget>[
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              children: item.selectedAddons
                  .map(
                    (addon) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(AppRadius.small),
                      ),
                      child: Text(addon.name, style: text.bodySmall),
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              QuantityStepper(
                quantity: item.quantity,
                onIncrement: () {
                  cart.addToCart(item.food, item.selectedAddons);
                },
                onDecrement: () => cart.removeFromCart(item),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => cart.removeItemCompletely(item),
                child: Text(
                  'Remove',
                  style: text.labelMedium?.copyWith(color: colors.error),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
