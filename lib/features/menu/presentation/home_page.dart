// Menu home: greeting, search, categories, popular dishes and full menu.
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
import 'package:food_delivery_app/features/menu/presentation/widgets/category_chips.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/food_card.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/featured_card.dart';
import 'package:food_delivery_app/features/menu/presentation/widgets/home_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  FoodCategory? _selectedCategory;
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

  List<Food> _visibleItems(List<Food> menu) {
    final query = _query.trim().toLowerCase();
    return menu.where((food) {
      final matchesCategory =
          _selectedCategory == null || food.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          food.name.toLowerCase().contains(query) ||
          food.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openFood(Food food) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => FoodPage(food: food),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = context.select<CartProvider, int>(
      (provider) => provider.totalItemCount,
    );

    return Scaffold(
      appBar: AppBar(
        title: const AppWordmark(small: true),
        actions: <Widget>[
          IconButton(
            tooltip: 'Open cart',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => const CartPage(),
                ),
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
                    final items = _visibleItems(cart.menu);
                    return CustomScrollView(
                      slivers: <Widget>[
                        SliverToBoxAdapter(
                          child: HomeHeader(searchController: _searchController),
                        ),
                        SliverToBoxAdapter(
                          child: CategoryChips(
                            selected: _selectedCategory,
                            onChanged: (category) {
                              setState(() => _selectedCategory = category);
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
                              title: AppStrings.noResultsTitle,
                              message: AppStrings.noResultsMessage,
                              actionLabel: 'Clear filters',
                              onAction: () {
                                _searchController.clear();
                                setState(() => _selectedCategory = null);
                              },
                            ),
                          )
                        else
                          SliverGrid(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              mainAxisSpacing: AppSpacing.md,
                              crossAxisSpacing: AppSpacing.md,
                              childAspectRatio: columns == 2 ? 1.05 : 1.18,
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.lg,
                                  ),
                                  child: FoodCard(
                                    food: items[index],
                                    onTap: () => _openFood(items[index]),
                                  ),
                                );
                              },
                              childCount: items.length,
                            ),
                          ),
                        const SliverToBoxAdapter(
                          child: SizedBox(height: AppSpacing.xl),
                        ),
                      ],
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
