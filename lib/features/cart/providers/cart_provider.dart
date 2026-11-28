// Cart state and receipt logic. This is the renamed Restaurant provider.
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';

import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/features/cart/models/cart_item.dart';
import 'package:food_delivery_app/features/menu/data/menu_data.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';

class CartProvider extends ChangeNotifier {
  static const String initialAddress = '123 Main Street, Anytown, USA';

  final List<CartItem> _cart = <CartItem>[];
  String _deliveryAddress = initialAddress;

  List<Food> get menu => MenuData.items;
  List<CartItem> get cart => _cart;
  String get deliveryAddress => _deliveryAddress;
  double get cartTotal => getTotalPrice();
  int get totalItemCount => getTotalItemCount();

  // Delivery stays free so the total matches the original app.
  double get deliveryFee => 0.0;

  void addToCart(Food food, List<FoodAddon> selectedAddons) {
    final existing = _cart.firstWhereOrNull(
      (item) =>
          item.food.name == food.name &&
          const ListEquality<FoodAddon>().equals(
            item.selectedAddons,
            selectedAddons,
          ),
    );

    if (existing != null) {
      existing.quantity++;
    } else {
      _cart.add(
        CartItem(food: food, selectedAddons: List<FoodAddon>.from(selectedAddons)),
      );
    }
    notifyListeners();
  }

  void removeFromCart(CartItem cartItem) {
    final index = _cart.indexOf(cartItem);
    if (index == -1) return;

    if (_cart[index].quantity > 1) {
      _cart[index].quantity--;
    } else {
      _cart.removeAt(index);
    }
    notifyListeners();
  }

  void removeItemCompletely(CartItem cartItem) {
    if (_cart.remove(cartItem)) notifyListeners();
  }

  double getTotalPrice() {
    var total = 0.0;
    for (final item in _cart) {
      total += item.totalPrice;
    }
    return total;
  }

  int getTotalItemCount() {
    var count = 0;
    for (final item in _cart) {
      count += item.quantity;
    }
    return count;
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  void updateDeliveryAddress(String address) {
    _deliveryAddress = address.trim();
    notifyListeners();
  }

  String displayCartReceipt() {
    final buffer = StringBuffer();
    buffer.writeln('Here is your receipt:');
    buffer.writeln('');
    buffer.writeln('Date: ${Formatters.dateTime(DateTime.now())}');
    buffer.writeln();
    buffer.writeln('________________________________________');

    for (final item in _cart) {
      buffer.writeln(
        '${item.quantity} x ${item.food.name} - ${Formatters.price(item.food.price)}',
      );
      if (item.selectedAddons.isNotEmpty) {
        buffer.writeln('  Addons: ${_formatAddons(item.selectedAddons)}');
      }
      buffer.writeln();
    }

    buffer.writeln('________________________________________');
    buffer.writeln();
    buffer.writeln('Total Items: ${getTotalItemCount()}');
    buffer.writeln('Total Price: ${Formatters.price(getTotalPrice())}');
    buffer.writeln('');
    buffer.writeln('Delivery Address: $_deliveryAddress');
    return buffer.toString();
  }

  String _formatAddons(List<FoodAddon> addons) {
    if (addons.isEmpty) return 'No addons selected';
    return addons
        .map((addon) => '${addon.name} (${Formatters.price(addon.price)})')
        .join(', ');
  }
}
