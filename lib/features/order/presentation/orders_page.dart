// Orders tab with Active and History views, refresh and cancel/reorder actions.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/app_dialog.dart';
import 'package:food_delivery_app/core/widgets/app_shell.dart';
import 'package:food_delivery_app/core/widgets/empty_state.dart';
import 'package:food_delivery_app/core/widgets/error_banner.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/order/models/order.dart';
import 'package:food_delivery_app/features/order/presentation/delivery_progress_page.dart';
import 'package:food_delivery_app/features/order/presentation/order_details_page.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/active_order_card.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/history_order_card.dart';
import 'package:food_delivery_app/features/order/providers/orders_provider.dart';

enum _OrderView { active, history }

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  _OrderView _view = _OrderView.active;

  void _openTracking(Order order) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => DeliveryProgressPage(order: order),
      ),
    );
  }

  void _openDetails(Order order) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => OrderDetailsPage(order: order),
      ),
    );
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

  void _reorder(Order order) {
    context.read<CartProvider>().reorder(order);
    AppShell.selectTab(1);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Items added back to your cart.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrdersProvider>();
    final orders = _view == _OrderView.active
        ? provider.activeOrders
        : provider.pastOrders;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > AppSpacing.maxContentWidth
                ? AppSpacing.maxContentWidth
                : constraints.maxWidth;
            return Center(
              child: SizedBox(
                width: width,
                child: RefreshIndicator(
                  onRefresh: () async => provider.refresh(),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    children: <Widget>[
                      Center(
                        child: SegmentedButton<_OrderView>(
                          showSelectedIcon: false,
                          segments: const <ButtonSegment<_OrderView>>[
                            ButtonSegment(
                              value: _OrderView.active,
                              label: Text('Active'),
                            ),
                            ButtonSegment(
                              value: _OrderView.history,
                              label: Text('History'),
                            ),
                          ],
                          selected: <_OrderView>{_view},
                          onSelectionChanged: (selection) {
                            setState(() => _view = selection.first);
                          },
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      if (provider.error != null && orders.isEmpty) ...<Widget>[
                        ErrorBanner(message: provider.error!),
                        const SizedBox(height: AppSpacing.lg),
                        Center(
                          child: TextButton(
                            onPressed: provider.refresh,
                            child: const Text('Try again'),
                          ),
                        ),
                      ] else if (provider.isLoading && orders.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.xl),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        )
                      else if (orders.isEmpty)
                        EmptyState(
                          title: _view == _OrderView.active
                              ? 'No active orders'
                              : 'No past orders yet',
                          message: _view == _OrderView.active
                              ? 'Your current orders will appear here.'
                              : 'Delivered orders will be saved here.',
                          actionLabel: 'Back to menu',
                          onAction: () => AppShell.selectTab(0),
                        )
                      else
                        Column(
                          children: <Widget>[
                            Text(
                              _view == _OrderView.active
                                  ? '${orders.length} active'
                                  : '${orders.length} delivered',
                              style: text.titleMedium,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            ...orders.map(
                              (order) => Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.md,
                                ),
                                child: _view == _OrderView.active
                                    ? ActiveOrderCard(
                                        order: order,
                                        onOpen: () => _openTracking(order),
                                        onCancel: () => _confirmCancel(order),
                                      )
                                    : HistoryOrderCard(
                                        order: order,
                                        onOpen: () => _openDetails(order),
                                        onReorder: () => _reorder(order),
                                      ),
                              ),
                            ),
                          ],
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
