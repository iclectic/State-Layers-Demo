import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/cart_model.dart';
import 'state/theme_model.dart';
import 'screens/home_screen.dart';

/// -------------------------------------------------------
/// State Management Demo Shop - main.dart
/// -----------------------------------
///
/// I use this file as the entry point of the application.
///
/// THREE LEVELS OF STATE DEMONSTRATED:
///
///   1. LOCAL STATE (setState)
///      → I keep quantity inside each ProductCard.
///      → Only that widget cares about it.
///
///   2. SHARED STATE (Provider - CartModel)
///      → I share the shopping cart across ProductCards,
///        the CartBadge, and the CartScreen.
///      → I use ChangeNotifierProvider so any descendant can
///        watch or read the cart.
///
///   3. APP-LEVEL GLOBAL STATE (Provider - ThemeModel)
///      → I treat the theme mode (light/dark) as app-wide state.
///      → I provide it at the root so MaterialApp itself can react.
///
/// MULTIPROVIDER
/// I wrap the entire app in MultiProvider to make both
/// CartModel and ThemeModel available anywhere in the tree.
/// I use this pattern when I have more than one ChangeNotifier.
/// -------------------------------------------------------

void main() {
  runApp(const DemoShopApp());
}

class DemoShopApp extends StatelessWidget {
  const DemoShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ── ROOT-LEVEL PROVIDERS ──
    // I create and provide my ChangeNotifiers here.
    // Both are available to every widget below this point.
    return MultiProvider(
      providers: [
        // Shared state: shopping cart
        ChangeNotifierProvider(create: (_) => CartModel()),

        // Global state: app theme
        ChangeNotifierProvider(create: (_) => ThemeModel()),
      ],
      child: Builder(
        builder: (context) {
          // I `watch` ThemeModel so MaterialApp rebuilds when
          // I toggle the theme.
          final themeModel = context.watch<ThemeModel>();

          return MaterialApp(
            title: 'State Management Demo Shop',
            debugShowCheckedModeBanner: false,

            //  Material 3 light theme -
            theme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.indigo,
              brightness: Brightness.light,
            ),

            // - Material 3 dark theme -
            darkTheme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.indigo,
              brightness: Brightness.dark,
            ),

            // ── Controlled by global state ──
            themeMode: themeModel.themeMode,

            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
