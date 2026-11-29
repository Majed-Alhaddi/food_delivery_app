// Greeting, delivery address and search field.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_images.dart';
import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/features/cart/presentation/widgets/address_dialog.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final address = context.select<CartProvider, String>(
      (provider) => provider.deliveryAddress,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          NetworkImageBox(
            imageUrl: AppImages.homeBanner,
            semanticLabel: 'A bright spread of food',
            aspectRatio: 2.8,
            radius: AppRadius.extraLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Good evening', style: text.headlineMedium),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${AppStrings.deliveringTo} $address',
                  style: text.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  maxLines: 2,
                ),
              ),
              TextButton(
                onPressed: () => showAddressDialog(context),
                child: const Text(AppStrings.change),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: searchController,
            style: text.bodyLarge,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: AppStrings.searchHint,
              prefixIcon: Icon(Icons.search, color: colors.onSurfaceVariant),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.medium),
                borderSide: BorderSide(color: colors.outlineVariant),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
