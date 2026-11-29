// Cart screen with item list, clear confirmation and checkout action.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/widgets/app_dialog.dart';
import 'package:food_delivery_app/core/widgets/empty_state.dart';
import 'package:food_delivery_app/core/widgets/primary_button.dart';
import 'package:food_delivery_app/features/cart/presentation/widgets/cart_item_card.dart';
import 'package:food_delivery_app/features/cart/presentation/widgets/order_summary.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/payment/presentation/payment_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AppDialog(
        title: 'Clear your bag?',
        message: 'All items will be removed. This cannot be undone.',
        primaryLabel: 'Clear bag',
        secondaryLabel: 'Keep items',
        onPrimary: () => Navigator.of(context).pop(true),
      ),
    );
    if (shouldClear == true && context.mounted) {
      context.read<CartProvider>().clearCart();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your bag'),
        actions: <Widget>[
          if (cart.cart.isNotEmpty)
            IconButton(
              tooltip: 'Clear bag',
              onPressed: () => _confirmClear(context),
              icon: Icon(Icons.delete_outline, color: colors.onSurface),
            ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: cart.cart.isEmpty
          ? EmptyState(
              title: AppStrings.emptyCartTitle,
              message: AppStrings.emptyCartMessage,
              actionLabel: 'Back to menu',
              onAction: () => Navigator.of(context).pop(),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth > AppSpacing.maxContentWidth
                    ? AppSpacing.maxContentWidth
                    : constraints.maxWidth;
                return Center(
                  child: SizedBox(
                    width: width,
                    child: ListView.separated(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      itemCount: cart.cart.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        return CartItemCard(item: cart.cart[index]);
                      },
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: cart.cart.isEmpty
          ? null
          : SafeArea(
              top: false,
              child: Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  border: Border(top: BorderSide(color: colors.outlineVariant)),
                ),
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const OrderSummary(),
                    const SizedBox(height: AppSpacing.md),
                    PrimaryButton(
                      label: 'Continue to payment',
                      icon: Icons.arrow_forward,
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => const PaymentPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
