// Provider and order status tests with no Firebase dependency.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';
import 'package:food_delivery_app/features/menu/providers/favorites_provider.dart';
import 'package:food_delivery_app/features/order/models/order.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('cart count and total update after adding an item', (
    WidgetTester tester,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final cart = CartProvider(prefs);
    await cart.load();

    await tester.pumpWidget(
      ChangeNotifierProvider<CartProvider>.value(
        value: cart,
        child: const MaterialApp(home: CartCounterView()),
      ),
    );

    cart.addToCart(cart.menu.first, const <FoodAddon>[]);
    await tester.pump();

    expect(find.text('1 item'), findsOneWidget);
    expect(find.text('\$8.99'), findsOneWidget);
  });

  test('favorites toggle is stored locally', () async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = FavoritesProvider(prefs);
    await favorites.load();

    expect(favorites.isFavorite('Classic Cheeseburger'), isFalse);
    favorites.toggle('Classic Cheeseburger');

    final reloaded = FavoritesProvider(prefs);
    await reloaded.load();
    expect(reloaded.isFavorite('Classic Cheeseburger'), isTrue);
  });

  test('order status follows the two and five minute windows', () {
    final placed = DateTime(2026, 1, 1, 12);
    final order = _testOrder(placed);

    expect(
      Order.statusFrom(placed, placed.add(const Duration(minutes: 1))),
      OrderStatus.preparing,
    );
    expect(
      Order.statusFrom(placed, placed.add(const Duration(minutes: 3))),
      OrderStatus.onTheWay,
    );
    expect(
      Order.statusFrom(placed, placed.add(const Duration(minutes: 6))),
      OrderStatus.delivered,
    );
    expect(order.status, isA<OrderStatus>());
    expect(order.shortId.startsWith('#'), isTrue);
  });
}

Order _testOrder(DateTime createdAt) {
  return Order(
    id: 'abcdef123456',
    userId: 'user-1',
    items: const <OrderItem>[
      OrderItem(
        name: 'Classic Cheeseburger',
        price: 8.99,
        quantity: 1,
        addOns: <String>[],
        imageUrl: '',
      ),
    ],
    subtotal: 8.99,
    deliveryFee: 0,
    total: 8.99,
    address: '123 Main Street',
    receiptText: 'Receipt',
    createdAt: createdAt,
  );
}

class CartCounterView extends StatelessWidget {
  const CartCounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CartProvider>(
        builder: (context, cart, child) => Column(
          children: <Widget>[
            Text('${cart.totalItemCount} item'),
            Text('\$${cart.cartTotal.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }
}
