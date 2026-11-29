// Clean delivered-order details with the exact saved receipt.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/core/widgets/app_shell.dart';
import 'package:food_delivery_app/core/widgets/price_row.dart';
import 'package:food_delivery_app/core/widgets/primary_button.dart';
import 'package:food_delivery_app/core/widgets/section_title.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/order/models/order.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/receipt_card.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key, required this.order});

  final Order order;

  void _reorder(BuildContext context) {
    context.read<CartProvider>().reorder(order);
    Navigator.of(context).pop();
    AppShell.selectTab(1);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(order.shortId)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > AppSpacing.maxContentWidth
                ? AppSpacing.maxContentWidth
                : constraints.maxWidth;
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: SizedBox(
                  width: width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(
                        OrderStatus.delivered.label,
                        style: text.titleLarge?.copyWith(color: colors.primary),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${Formatters.date(order.placedAt)} · ${Formatters.time(order.placedAt)}',
                        style: text.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionTitle(title: 'Items'),
                      AppCard(
                        child: Column(
                          children: order.items
                              .map(
                                (item) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: AppSpacing.xs,
                                  ),
                                  child: Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: Text(
                                          '${item.quantity}x ${item.name}',
                                          style: text.bodyMedium,
                                        ),
                                      ),
                                      Text(
                                        Formatters.price(item.lineTotal),
                                        style: text.titleSmall,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionTitle(title: AppStrings.total),
                      AppCard(
                        child: Column(
                          children: <Widget>[
                            PriceRow(
                              label: AppStrings.subtotal,
                              value: Formatters.price(order.subtotal),
                            ),
                            PriceRow(
                              label: AppStrings.delivery,
                              value: order.deliveryFee == 0
                                  ? AppStrings.free
                                  : Formatters.price(order.deliveryFee),
                            ),
                            const Divider(),
                            PriceRow(
                              label: AppStrings.total,
                              value: Formatters.price(order.total),
                              emphasized: true,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionTitle(title: 'Delivered to'),
                      AppCard(
                        child: Text(order.address, style: text.bodyMedium),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      ReceiptCard(receipt: order.receiptText),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        label: 'Reorder',
                        onPressed: () => _reorder(context),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
