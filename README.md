# State Management Demo Shop

I built this small, production-quality Flutter app for a live conference demo about state management.

The goal is to clearly demonstrate **three levels of state** in a single, easy-to-teach example:

- **Local state (inside a widget)**
  - Each `ProductCard` manages its own quantity using `setState`.
- **Shared state (feature-level) with Provider**
  - A `CartModel` (`ChangeNotifier`) stores cart contents and drives the cart badge + cart screen.
- **App-level global state with Provider**
  - A `ThemeModel` (`ChangeNotifier`) toggles light/dark mode and updates `MaterialApp`.

## Screens

- **Home**: Product list with per-card quantity selector + “Add to cart”
- **Cart**: Cart items, empty state, remove actions, totals section

## Architecture

I organised the code to keep the demo clear and explainable:

```
lib/
  main.dart
  models/
    product.dart
    cart_item.dart
  state/
    cart_model.dart
    theme_model.dart
  screens/
    home_screen.dart
    cart_screen.dart
  widgets/
    product_card.dart
    cart_badge.dart
```

## Running the app

```bash
flutter pub get
flutter run
```

## Notes for the demo

- I intentionally keep the UI minimal (Material 3) so the focus stays on state management.
- I used `context.watch<T>()` when I want a widget to rebuild on state changes.
- I used `context.read<T>()` inside callbacks (e.g. `onPressed`) to trigger actions without subscribing.
