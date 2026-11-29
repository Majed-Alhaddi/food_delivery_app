// Menu item, category and add-on models.
enum FoodCategory {
  burger,
  sides,
  pizza,
  salad,
  dessert,
  drink;

  String get label => switch (this) {
        FoodCategory.burger => 'Burgers',
        FoodCategory.sides => 'Sides',
        FoodCategory.pizza => 'Pizza',
        FoodCategory.salad => 'Salads',
        FoodCategory.dessert => 'Desserts',
        FoodCategory.drink => 'Drinks',
      };
}

class FoodAddon {
  const FoodAddon({required this.name, required this.price});

  final String name;
  final double price;

  @override
  bool operator ==(Object other) =>
      other is FoodAddon && other.name == name && other.price == price;

  @override
  int get hashCode => Object.hash(name, price);
}

class Food {
  const Food({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.availableAddons,
  });

  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final FoodCategory category;
  final List<FoodAddon> availableAddons;
}
