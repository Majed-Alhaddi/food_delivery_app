// Subtotal, delivery and total rows plus the delivery address.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/price_row.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final cart = context.watch<CartProvider>();
    final deliveryFee = cart.deliveryFee;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        PriceRow(
          label: AppStrings.subtotal,
          value: Formatters.price(cart.cartTotal),
        ),
        PriceRow(
          label: AppStrings.delivery,
          value: deliveryFee == 0
              ? AppStrings.free
              : Formatters.price(deliveryFee),
        ),
        const Divider(),
        PriceRow(
          label: AppStrings.total,
          value: Formatters.price(cart.cartTotal + deliveryFee),
          emphasized: true,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          '${AppStrings.deliveringTo} ${cart.deliveryAddress}',
          style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
