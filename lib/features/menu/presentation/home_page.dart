// Menu home: banner, active order, search, filters, popular dishes and menu.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/widgets/empty_state.dart';
import 'package:food_delivery_app/core/widgets/section_title.dart';
import 'package:food_delivery_app/core/widgets/wordmark.dart';
import 'package:food_delivery_app/features/cart/presentation/cart_page.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/menu/models/food.dart';
import 'package:food_delivery_app/features/menu/presentation/food_page.dart';
import 'package:food_delivery_app/features/menu/providers/favorites_provider.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/category_chips.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/food_card.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/featured_card.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/home_header.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/active_order_banner.dart';
import 'package:food_delivery_app/features/order/providers/orders_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  FoodCategory? _selectedCategory;
  bool _favoritesOnly = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _query = _searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Food> _visibleItems(List<Food> menu, FavoritesProvider favorites) {
    final query = _query.trim().toLowerCase();
    return menu.where((food) {
      final matchesCategory =
          _selectedCategory == null || food.category == _selectedCategory;
      final matchesFavorite =
          !_favoritesOnly || favorites.isFavorite(food.name);
      final matchesQuery =
          query.isEmpty ||
          food.name.toLowerCase().contains(query) ||
          food.description.toLowerCase().contains(query);
      return matchesCategory && matchesFavorite && matchesQuery;
    }).toList();
  }

  void _openFood(Food food) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => FoodPage(food: food)));
  }

  Future<void> _refresh() async {
    context.read<OrdersProvider>().refresh();
    setState(() {});
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _selectedCategory = null;
      _favoritesOnly = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = context.select<CartProvider, int>(
      (provider) => provider.totalItemCount,
    );
    final favorites = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const AppWordmark(small: true),
        actions: <Widget>[
          IconButton(
            tooltip: 'Open cart',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (context) => const CartPage()),
              );
            },
            icon: Badge(
              isLabelVisible: itemCount > 0,
              label: Text('$itemCount'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > AppSpacing.maxContentWidth
                ? AppSpacing.maxContentWidth
                : constraints.maxWidth;
            final columns = width >= 600 ? 2 : 1;

            return Center(
              child: SizedBox(
                width: width,
                child: Consumer<CartProvider>(
                  builder: (context, cart, child) {
                    final items = _visibleItems(cart.menu, favorites);
                    return RefreshIndicator(
                      onRefresh: _refresh,
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: <Widget>[
                          SliverToBoxAdapter(
                            child: HomeHeader(
                              searchController: _searchController,
                            ),
                          ),
                          const SliverToBoxAdapter(child: ActiveOrderBanner()),
                          SliverToBoxAdapter(
                            child: CategoryChips(
                              selected: _selectedCategory,
                              favoritesOnly: _favoritesOnly,
                              onChanged: (category) {
                                setState(() => _selectedCategory = category);
                              },
                              onFavoritesChanged: (value) {
                                setState(() => _favoritesOnly = value);
                              },
                            ),
                          ),
                          const SliverToBoxAdapter(
                            child: SectionTitle(title: AppStrings.popular),
                          ),
                          SliverToBoxAdapter(
                            child: SizedBox(
                              height: AppSpacing.featuredSectionHeight,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.lg,
                                ),
                                itemCount: cart.menu.take(4).length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: AppSpacing.md),
                                itemBuilder: (context, index) {
                                  final food = cart.menu[index];
                                  return FeaturedCard(
                                    food: food,
                                    width: AppSpacing.featuredCardWidth,
                                    onTap: () => _openFood(food),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SliverToBoxAdapter(
                            child: SectionTitle(title: AppStrings.fullMenu),
                          ),
                          if (items.isEmpty)
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: EmptyState(
                                title: _favoritesOnly
                                    ? 'No favorites yet'
                                    : AppStrings.noResultsTitle,
                                message: _favoritesOnly
                                    ? 'Save a dish to see it here.'
                                    : AppStrings.noResultsMessage,
                                actionLabel: 'Back to menu',
                                onAction: _clearFilters,
                              ),
                            )
                          else
                            SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    mainAxisSpacing: AppSpacing.md,
                                    crossAxisSpacing: AppSpacing.md,
                                    childAspectRatio: columns == 2
                                        ? 1.05
                                        : 0.98,
                                  ),
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                final food = items[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.lg,
                                  ),
                                  child: FoodCard(
                                    food: food,
                                    isFavorite: favorites.isFavorite(food.name),
                                    onToggleFavorite: () =>
                                        favorites.toggle(food.name),
                                    onTap: () => _openFood(food),
                                  ),
                                );
                              }, childCount: items.length),
                            ),
                          const SliverToBoxAdapter(
                            child: SizedBox(height: AppSpacing.xl),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
