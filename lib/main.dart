// App entry point: Firebase, saved settings, providers and root widget.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:food_delivery_app/app.dart';
import 'package:food_delivery_app/firebase_options.dart';
import 'package:food_delivery_app/core/theme/theme_provider.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final preferences = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider(preferences)),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const FoodDeliveryApp(),
    ),
  );
}
