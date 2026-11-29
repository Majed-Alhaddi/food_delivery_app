// Food details with selectable add-ons and a live total.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/core/widgets/section_title.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';
import 'package:food_delivery_app/features/menu/providers/favorites_provider.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/add_to_cart_bar.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/addon_tile.dart';

class FoodPage extends StatefulWidget {
  const FoodPage({super.key, required this.food});

  final Food food;

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  final Set<FoodAddon> _selectedAddons = <FoodAddon>{};

  double get _total {
    final addons = _selectedAddons.fold<double>(
      0,
      (sum, addon) => sum + addon.price,
    );
    return widget.food.price + addons;
  }

  void _addToCart() {
    final selected = widget.food.availableAddons
        .where(_selectedAddons.contains)
        .toList();
    context.read<CartProvider>().addToCart(widget.food, selected);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isFavorite = context.select<FavoritesProvider, bool>(
      (provider) => provider.isFavorite(widget.food.name),
    );

    return Scaffold(
      body: Stack(
        children: <Widget>[
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: AppSpacing.buttonHeight + AppSpacing.xxl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  NetworkImageBox(
                    imageUrl: widget.food.imageUrl,
                    semanticLabel: widget.food.name,
                    aspectRatio: 1.15,
                    radius: AppRadius.none,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                widget.food.category.label,
                                style: text.labelMedium?.copyWith(
                                  color: colors.primary,
                                ),
                              ),
                            ),
                            OutlinedButton(
                              onPressed: () => context
                                  .read<FavoritesProvider>()
                                  .toggle(widget.food.name),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(
                                  AppSpacing.minTapTarget,
                                  AppSpacing.minTapTarget,
                                ),
                                side: BorderSide(
                                  color: isFavorite
                                      ? colors.primary
                                      : colors.outlineVariant,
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
                        const SizedBox(height: AppSpacing.sm),
                        Text(widget.food.name, style: text.headlineMedium),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          Formatters.price(widget.food.price),
                          style: text.titleLarge?.copyWith(
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(widget.food.description, style: text.bodyMedium),
                        const Divider(),
                        const SectionTitle(title: 'Make it yours'),
                        if (widget.food.availableAddons.isEmpty)
                          Text(
                            'No extras for this dish.',
                            style: text.bodyMedium,
                          )
                        else
                          Column(
                            children: widget.food.availableAddons.map((addon) {
                              return AddonTile(
                                addon: addon,
                                selected: _selectedAddons.contains(addon),
                                onChanged: (selected) {
                                  setState(() {
                                    if (selected) {
                                      _selectedAddons.add(addon);
                                    } else {
                                      _selectedAddons.remove(addon);
                                    }
                                  });
                                },
                              );
                            }).toList(),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: CircleAvatar(
                    backgroundColor: colors.surface,
                    radius: AppSpacing.minTapTarget / 2,
                    child: IconButton(
                      tooltip: 'Go back',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.arrow_back, color: colors.onSurface),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: AddToCartBar(total: _total, onAdd: _addToCart),
      ),
    );
  }
}
