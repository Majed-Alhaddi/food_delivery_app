// App entry point: Firebase, saved settings, providers and root widget.
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:food_delivery_app/app.dart';
import 'package:food_delivery_app/firebase_options.dart';
import 'package:food_delivery_app/core/theme/theme_provider.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/menu/providers/favorites_provider.dart';
import 'package:food_delivery_app/features/onboarding/providers/onboarding_provider.dart';
import 'package:food_delivery_app/features/order/providers/orders_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  if (!kIsWeb) {
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
    );
  }

  final preferences = await SharedPreferences.getInstance();
  final cart = CartProvider(preferences);
  await cart.load();
  final favorites = FavoritesProvider(preferences);
  await favorites.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider(preferences)),
        ChangeNotifierProvider.value(value: cart),
        ChangeNotifierProvider.value(value: favorites),
        ChangeNotifierProvider(create: (_) => OnboardingProvider(preferences)),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
      ],
      child: const FoodDeliveryApp(),
    ),
  );
}
