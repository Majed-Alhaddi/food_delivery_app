// Cart state, simple JSON persistence and receipt logic.
import 'dart:async';
import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/features/cart/models/cart_item.dart';
import 'package:food_delivery_app/features/menu/data/menu_data.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';
import 'package:food_delivery_app/features/order/models/order.dart';

class CartProvider extends ChangeNotifier {
  static const String initialAddress = '123 Main Street, Anytown, USA';
  static const String _storageKey = 'cart_v1';

  CartProvider(this._prefs);

  final SharedPreferences _prefs;
  final List<CartItem> _cart = <CartItem>[];
  String _deliveryAddress = initialAddress;

  List<Food> get menu => MenuData.items;
  List<CartItem> get cart => List<CartItem>.unmodifiable(_cart);
  String get deliveryAddress => _deliveryAddress;
  double get cartTotal => getTotalPrice();
  int get totalItemCount => getTotalItemCount();

  // Delivery stays free so the total matches the original app.
  double get deliveryFee => 0.0;

  List<OrderItem> get orderItems => _cart.map(_toOrderItem).toList();

  Future<void> load() async {
    final raw = _prefs.getString(_storageKey);
    if (raw == null) return;

    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      _deliveryAddress = decoded['address'] as String? ?? initialAddress;
      final savedItems =
          decoded['items'] as List<dynamic>? ?? const <dynamic>[];

      for (final entry in savedItems) {
        final item = entry as Map<String, dynamic>;
        final name = item['name'] as String?;
        final food = MenuData.items.firstWhereOrNull(
          (candidate) => candidate.name == name,
        );
        if (food == null) continue;

        final addonNames = List<String>.from(
          item['addOns'] as List<dynamic>? ?? const <dynamic>[],
        );
        final addons = food.availableAddons
            .where((addon) => addonNames.contains(addon.name))
            .toList();
        final quantity = item['quantity'] as int? ?? 1;

        _cart.add(
          CartItem(
            food: food,
            selectedAddons: addons,
            quantity: quantity < 1 ? 1 : quantity,
          ),
        );
      }
      notifyListeners();
    } catch (_) {
      // Ignore malformed local cart data and start fresh.
    }
  }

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
        CartItem(
          food: food,
          selectedAddons: List<FoodAddon>.from(selectedAddons),
        ),
      );
    }
    _persist();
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
    _persist();
    notifyListeners();
  }

  void removeItemCompletely(CartItem cartItem) {
    if (_cart.remove(cartItem)) {
      _persist();
      notifyListeners();
    }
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
    _persist();
    notifyListeners();
  }

  void updateDeliveryAddress(String address) {
    _deliveryAddress = address.trim();
    _persist();
    notifyListeners();
  }

  void reorder(Order order) {
    _cart.clear();
    _deliveryAddress = order.address;

    for (final saved in order.items) {
      final food = MenuData.items.firstWhereOrNull(
        (candidate) => candidate.name == saved.name,
      );
      if (food == null) continue;

      final addons = food.availableAddons
          .where((addon) => saved.addOns.contains(addon.name))
          .toList();
      _cart.add(
        CartItem(
          food: food,
          selectedAddons: addons,
          quantity: saved.quantity < 1 ? 1 : saved.quantity,
        ),
      );
    }

    _persist();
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

  OrderItem _toOrderItem(CartItem item) {
    return OrderItem(
      name: item.food.name,
      price: item.unitPrice,
      quantity: item.quantity,
      addOns: item.selectedAddons.map((addon) => addon.name).toList(),
      imageUrl: item.food.imageUrl,
    );
  }

  String _formatAddons(List<FoodAddon> addons) {
    if (addons.isEmpty) return 'No addons selected';
    return addons
        .map((addon) => '${addon.name} (${Formatters.price(addon.price)})')
        .join(', ');
  }

  void _persist() {
    final encoded = jsonEncode(<String, Object?>{
      'address': _deliveryAddress,
      'items': _cart
          .map(
            (item) => <String, Object?>{
              'name': item.food.name,
              'addOns': item.selectedAddons.map((addon) => addon.name).toList(),
              'quantity': item.quantity,
            },
          )
          .toList(),
    });
    unawaited(_prefs.setString(_storageKey, encoded));
  }
}
