// One menu item in the cart, including its chosen add-ons and quantity.
import 'package:food_delivery_app/features/menu/models/food.dart';

class CartItem {
  CartItem({
    required this.food,
    required this.selectedAddons,
    this.quantity = 1,
  });

  final Food food;
  final List<FoodAddon> selectedAddons;
  int quantity;

  double get unitPrice {
    final addonsTotal = selectedAddons.fold<double>(
      0,
      (sum, addon) => sum + addon.price,
    );
    return food.price + addonsTotal;
  }

  double get totalPrice => unitPrice * quantity;
}
