// Current delivery address with an edit action.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/features/cart/presentation/widgets/address_dialog.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';

class SettingsAddressCard extends StatelessWidget {
  const SettingsAddressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final address = context.select<CartProvider, String>(
      (provider) => provider.deliveryAddress,
    );

    return AppCard(
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Delivery address', style: text.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(address, style: text.bodySmall),
              ],
            ),
          ),
          TextButton(
            onPressed: () => showAddressDialog(context),
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }
}
