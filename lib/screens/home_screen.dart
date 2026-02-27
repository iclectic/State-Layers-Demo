import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../state/theme_model.dart';
import '../widgets/cart_badge.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

/// -------------------------------------------------------
/// HomeScreen
/// -------------------------------------------------------
///
/// I display the product catalogue as a scrollable list of
/// ProductCard widgets. The AppBar contains:
///   • A CartBadge (shared state — watches CartModel)
///   • A theme toggle button (global state — reads ThemeModel)
///
/// TEACHING POINTS:
///   1. The product list itself is static data — no state needed.
///   2. Each ProductCard manages its own quantity (local state).
///   3. The CartBadge subscribes to CartModel (shared state).
///   4. The theme toggle fires an action on ThemeModel (global state).
/// -------------------------------------------------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo Shop'),
        centerTitle: false,
        actions: [
          // ── GLOBAL STATE: theme toggle ──
          // I use `read` (not `watch`) because this callback only
          // needs to FIRE an action, not rebuild this widget.
          IconButton(
            icon: Icon(
              // I use `watch` here so the icon reacts to theme changes.
              context.watch<ThemeModel>().isDark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () => context.read<ThemeModel>().toggleTheme(),
            tooltip: 'Toggle Theme',
          ),

          // ── SHARED STATE: cart badge ──
          CartBadge(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
      ),

      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: fakeCatalogue.length,
        separatorBuilder: (_, a) => const SizedBox(height: 12),
        itemBuilder: (_, index) {
          // Each ProductCard is an independent StatefulWidget with
          // its own local quantity state.
          return ProductCard(product: fakeCatalogue[index]);
        },
      ),
    );
  }
}
