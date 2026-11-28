// Static menu. Prices and add-ons match the original app.
import 'package:food_delivery_app/core/constants/app_images.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';

abstract final class MenuData {
  static const List<Food> items = <Food>[
    Food(
      name: 'Classic Cheeseburger',
      description:
          'Juicy beef patty with cheddar cheese, lettuce, tomato, and our special sauce.',
      price: 8.99,
      imageUrl: AppImages.classicBurger,
      category: FoodCategory.burger,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Cheese', price: 1.00),
        FoodAddon(name: 'Bacon', price: 1.50),
        FoodAddon(name: 'Lettuce', price: 0.50),
      ],
    ),
    Food(
      name: 'Bacon Burger',
      description:
          'Grilled beef patty topped with crispy bacon, cheddar cheese, and BBQ sauce.',
      price: 9.99,
      imageUrl: AppImages.baconBurger,
      category: FoodCategory.burger,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Bacon', price: 1.50),
        FoodAddon(name: 'Avocado', price: 1.00),
        FoodAddon(name: 'Onion Rings', price: 1.00),
      ],
    ),
    Food(
      name: 'Mushroom Swiss Burger',
      description: 'Beef patty topped with sautéed mushrooms and Swiss cheese.',
      price: 10.49,
      imageUrl: AppImages.mushroomBurger,
      category: FoodCategory.burger,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Swiss', price: 1.00),
        FoodAddon(name: 'Caramelized Onions', price: 0.75),
      ],
    ),
    Food(
      name: 'Crispy Chicken Burger',
      description: 'Crispy chicken breast with lettuce and creamy mayo.',
      price: 9.49,
      imageUrl: AppImages.crispyChickenBurger,
      category: FoodCategory.burger,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Pickles', price: 0.50),
        FoodAddon(name: 'Cheddar', price: 1.00),
      ],
    ),
    Food(
      name: 'Veggie Burger',
      description: 'Seasoned veggie patty with fresh tomato and avocado.',
      price: 8.49,
      imageUrl: AppImages.veggieBurger,
      category: FoodCategory.burger,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Avocado', price: 1.00),
        FoodAddon(name: 'Vegan Cheese', price: 1.00),
      ],
    ),
    Food(
      name: 'French Fries',
      description: 'Crispy golden fries served with ketchup.',
      price: 3.99,
      imageUrl: AppImages.fries,
      category: FoodCategory.sides,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Cheese Sauce', price: 0.99),
        FoodAddon(name: 'Chili', price: 1.50),
        FoodAddon(name: 'Garlic Aioli', price: 0.75),
      ],
    ),
    Food(
      name: 'Onion Rings',
      description: 'Crispy battered onion rings served with ranch dip.',
      price: 4.99,
      imageUrl: AppImages.onionRings,
      category: FoodCategory.sides,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Spicy Mayo', price: 0.75),
        FoodAddon(name: 'BBQ Sauce', price: 0.50),
        FoodAddon(name: 'Cheese Dip', price: 1.00),
      ],
    ),
    Food(
      name: 'Mozzarella Sticks',
      description: 'Golden fried mozzarella served with marinara sauce.',
      price: 5.49,
      imageUrl: AppImages.mozzarellaSticks,
      category: FoodCategory.sides,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Marinara', price: 0.50),
      ],
    ),
    Food(
      name: 'Loaded Potato Wedges',
      description: 'Seasoned potato wedges topped with cheese and herbs.',
      price: 5.99,
      imageUrl: AppImages.potatoWedges,
      category: FoodCategory.sides,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Sour Cream', price: 0.75),
        FoodAddon(name: 'Bacon Bits', price: 1.00),
      ],
    ),
    Food(
      name: 'Garden Side Salad',
      description: 'Fresh greens, cucumber, tomato, and house dressing.',
      price: 4.49,
      imageUrl: AppImages.gardenSalad,
      category: FoodCategory.sides,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Feta Cheese', price: 0.75),
      ],
    ),
    Food(
      name: 'Margherita Pizza',
      description: 'Tomato, mozzarella, and fresh basil on a crisp crust.',
      price: 12.99,
      imageUrl: AppImages.margheritaPizza,
      category: FoodCategory.pizza,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Mozzarella', price: 1.50),
      ],
    ),
    Food(
      name: 'Pepperoni Pizza',
      description: 'Classic pizza topped with pepperoni and mozzarella.',
      price: 14.99,
      imageUrl: AppImages.pepperoniPizza,
      category: FoodCategory.pizza,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Pepperoni', price: 1.50),
      ],
    ),
    Food(
      name: 'BBQ Chicken Pizza',
      description: 'Grilled chicken, BBQ sauce, red onion, and cheese.',
      price: 15.99,
      imageUrl: AppImages.bbqChickenPizza,
      category: FoodCategory.pizza,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Jalapeños', price: 0.75),
      ],
    ),
    Food(
      name: 'Four Cheese Pizza',
      description:
          'A rich blend of mozzarella, cheddar, parmesan, and blue cheese.',
      price: 15.49,
      imageUrl: AppImages.fourCheesePizza,
      category: FoodCategory.pizza,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Chili Flakes', price: 0.25),
      ],
    ),
    Food(
      name: 'Veggie Supreme Pizza',
      description: 'Bell peppers, olives, mushrooms, and red onion.',
      price: 13.99,
      imageUrl: AppImages.veggiePizza,
      category: FoodCategory.pizza,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Olives', price: 0.75),
      ],
    ),
    Food(
      name: 'Classic Caesar Salad',
      description: 'Crisp romaine, parmesan, croutons, and Caesar dressing.',
      price: 8.99,
      imageUrl: AppImages.caesarSalad,
      category: FoodCategory.salad,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Grilled Chicken', price: 2.50),
      ],
    ),
    Food(
      name: 'Greek Salad',
      description: 'Tomato, cucumber, olives, red onion, and feta cheese.',
      price: 9.49,
      imageUrl: AppImages.greekSalad,
      category: FoodCategory.salad,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Feta', price: 1.00),
      ],
    ),
    Food(
      name: 'Avocado Garden Salad',
      description: 'Mixed greens with avocado, tomato, cucumber, and seeds.',
      price: 10.49,
      imageUrl: AppImages.avocadoSalad,
      category: FoodCategory.salad,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Lemon Dressing', price: 0.50),
      ],
    ),
    Food(
      name: 'Quinoa Power Salad',
      description:
          'Quinoa, leafy greens, roasted vegetables, and citrus dressing.',
      price: 10.99,
      imageUrl: AppImages.quinoaSalad,
      category: FoodCategory.salad,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Grilled Chicken', price: 2.50),
      ],
    ),
    Food(
      name: 'Strawberry Spinach Salad',
      description: 'Baby spinach, strawberries, walnuts, and feta.',
      price: 9.99,
      imageUrl: AppImages.strawberrySalad,
      category: FoodCategory.salad,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Balsamic Dressing', price: 0.50),
      ],
    ),
    Food(
      name: 'Chocolate Cake',
      description:
          'Moist chocolate cake finished with rich chocolate frosting.',
      price: 6.49,
      imageUrl: AppImages.chocolateCake,
      category: FoodCategory.dessert,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Vanilla Ice Cream', price: 1.50),
      ],
    ),
    Food(
      name: 'New York Cheesecake',
      description: 'Creamy cheesecake with a buttery biscuit base.',
      price: 6.99,
      imageUrl: AppImages.cheesecake,
      category: FoodCategory.dessert,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Berry Compote', price: 0.75),
      ],
    ),
    Food(
      name: 'Apple Pie',
      description: 'Warm spiced apples baked in a flaky golden crust.',
      price: 5.99,
      imageUrl: AppImages.applePie,
      category: FoodCategory.dessert,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Whipped Cream', price: 0.75),
      ],
    ),
    Food(
      name: 'Tiramisu',
      description: 'Espresso-soaked layers with mascarpone cream and cocoa.',
      price: 6.99,
      imageUrl: AppImages.tiramisu,
      category: FoodCategory.dessert,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Cocoa', price: 0.25),
      ],
    ),
    Food(
      name: 'Chocolate Brownie',
      description: 'Fudgy chocolate brownie with a crisp top.',
      price: 4.99,
      imageUrl: AppImages.brownie,
      category: FoodCategory.dessert,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Vanilla Ice Cream', price: 1.50),
      ],
    ),
    Food(
      name: 'Fresh Lemonade',
      description: 'Refreshing lemon juice served chilled.',
      price: 3.49,
      imageUrl: AppImages.lemonade,
      category: FoodCategory.drink,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Mint', price: 0.50),
      ],
    ),
    Food(
      name: 'Iced Coffee',
      description: 'Smooth cold-brew coffee poured over ice.',
      price: 4.49,
      imageUrl: AppImages.icedCoffee,
      category: FoodCategory.drink,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Vanilla Syrup', price: 0.50),
      ],
    ),
    Food(
      name: 'Strawberry Smoothie',
      description: 'Blended strawberries and yogurt for a fruity treat.',
      price: 5.49,
      imageUrl: AppImages.smoothie,
      category: FoodCategory.drink,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Protein Boost', price: 1.00),
      ],
    ),
    Food(
      name: 'Iced Tea',
      description: 'Freshly brewed black tea served over ice.',
      price: 2.99,
      imageUrl: AppImages.icedTea,
      category: FoodCategory.drink,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Lemon Slice', price: 0.25),
      ],
    ),
    Food(
      name: 'Orange Juice',
      description: 'Chilled juice made from sweet oranges.',
      price: 3.99,
      imageUrl: AppImages.orangeJuice,
      category: FoodCategory.drink,
      availableAddons: <FoodAddon>[
        FoodAddon(name: 'Extra Ice', price: 0.00),
      ],
    ),
  ];

  static List<Food> get featured => items.take(4).toList();
}
