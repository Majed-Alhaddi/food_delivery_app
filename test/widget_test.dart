// Basic provider test: adding an item updates count and total.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';

void main() {
  testWidgets('cart count and total update after adding an item',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<CartProvider>(
        create: (_) => CartProvider(),
        child: const MaterialApp(home: CartCounterView()),
      ),
    );

    final cart = tester.element(find.byType(CartCounterView)).read<CartProvider>();
    cart.addToCart(cart.menu.first, const <FoodAddon>[]);
    await tester.pump();

    expect(find.text('1 item'), findsOneWidget);
    expect(find.text('\$8.99'), findsOneWidget);
  });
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
