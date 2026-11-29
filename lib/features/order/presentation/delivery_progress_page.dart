// Per-order tracking with live status, receipt, driver and safe cancel.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/app_dialog.dart';
import 'package:food_delivery_app/core/widgets/app_shell.dart';
import 'package:food_delivery_app/core/widgets/primary_button.dart';
import 'package:food_delivery_app/core/widgets/section_title.dart';
import 'package:food_delivery_app/features/order/models/order.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/driver_card.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/progress_steps.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/receipt_card.dart';
import 'package:food_delivery_app/features/order/providers/orders_provider.dart';

class DeliveryProgressPage extends StatefulWidget {
  const DeliveryProgressPage({super.key, required this.order});

  final Order order;

  @override
  State<DeliveryProgressPage> createState() => _DeliveryProgressState();
}

class _DeliveryProgressState extends State<DeliveryProgressPage> {
  void _backToOrders() {
    AppShell.selectTab(2);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _confirmCancel(Order order) {
    showDialog<void>(
      context: context,
      builder: (context) => AppDialog(
        title: 'Cancel this order?',
        message: 'This can only be done while the order is preparing.',
        primaryLabel: 'Cancel order',
        secondaryLabel: 'Keep order',
        onPrimary: () {
          Navigator.of(context).pop();
          unawaited(_cancel(order));
        },
        onSecondary: () => Navigator.of(context).pop(),
      ),
    );
  }

  Future<void> _cancel(Order order) async {
    try {
      await context.read<OrdersProvider>().cancelOrder(order.id);
      if (!mounted) return;
      _backToOrders();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Order cancelled.')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order could not be cancelled.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final liveOrder =
        context.watch<OrdersProvider>().find(widget.order.id) ?? widget.order;

    return Scaffold(
      appBar: AppBar(title: Text('Order ${liveOrder.shortId}')),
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
                        'Thank you for your order',
                        style: text.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'We are getting your food ready. Sit tight.',
                        style: text.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Saved to your order history.',
                        style: text.bodyMedium?.copyWith(color: colors.primary),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionTitle(title: 'Delivery progress'),
                      ProgressSteps(status: liveOrder.status),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionTitle(title: 'Your driver'),
                      DriverCard(status: liveOrder.status),
                      const SizedBox(height: AppSpacing.xl),
                      ReceiptCard(receipt: liveOrder.receiptText),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        label: 'Back to orders',
                        onPressed: _backToOrders,
                      ),
                      if (liveOrder.status ==
                          OrderStatus.preparing) ...<Widget>[
                        const SizedBox(height: AppSpacing.sm),
                        Center(
                          child: TextButton(
                            onPressed: () => _confirmCancel(liveOrder),
                            child: const Text('Cancel order'),
                          ),
                        ),
                      ],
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
