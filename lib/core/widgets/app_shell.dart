// Bottom navigation shell shared by menu, cart, orders and settings.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/cart/presentation/cart_page.dart';
import 'package:food_delivery_app/features/menu/presentation/home_page.dart';
import 'package:food_delivery_app/features/order/presentation/orders_page.dart';
import 'package:food_delivery_app/features/order/providers/orders_provider.dart';
import 'package:food_delivery_app/features/settings/presentation/settings_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  static final ValueNotifier<int> tabIndex = ValueNotifier<int>(0);

  static void selectTab(int index) {
    if (index >= 0 && index < 4) tabIndex.value = index;
  }

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = AppShell.tabIndex.value;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    CartPage(),
    OrdersPage(),
    SettingsPage(),
  ];

  @override
  void initState() {
    super.initState();
    AppShell.tabIndex.addListener(_onTabChanged);
  }

  @override
  void dispose() {
    AppShell.tabIndex.removeListener(_onTabChanged);
    super.dispose();
  }

  void _onTabChanged() {
    if (!mounted) return;
    setState(() => _selectedIndex = AppShell.tabIndex.value);
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = context.select<CartProvider, int>(
      (provider) => provider.totalItemCount,
    );
    final activeCount = context.select<OrdersProvider, int>(
      (provider) => provider.activeOrders.length,
    );

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          AppShell.selectTab(index);
          _onTabChanged();
        },
        destinations: <Widget>[
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: itemCount > 0,
              label: Text('$itemCount'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: const Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: activeCount > 0,
              label: Text('$activeCount'),
              child: const Icon(Icons.receipt_long_outlined),
            ),
            selectedIcon: const Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          const NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
