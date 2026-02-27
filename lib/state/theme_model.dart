import 'package:flutter/material.dart';

/// -------------------------------------------------------
/// ThemeModel — APP-LEVEL GLOBAL STATE (Provider + ChangeNotifier)
/// -------------------------------------------------------
///
/// WHY GLOBAL STATE?
/// I treat theme as global because it affects the ENTIRE application —
/// every screen, every widget. It must live at the very top of the widget
/// tree so that MaterialApp can react to changes.
///
/// I consider this the broadest kind of state: it is not specific to one
/// feature (like the cart) and it changes how the whole app looks.
///
/// I provide it via MultiProvider alongside CartModel and I consume
/// it in MaterialApp's `theme` / `darkTheme` / `themeMode` params.
///
/// Toggle is triggered from the AppBar icon button using
///   `context.read<ThemeModel>().toggleTheme()`
/// I use `read` (not `watch`) in the callback because I only
/// need to fire the action, not rebuild the button itself.
/// MaterialApp watches the model and rebuilds the entire tree
/// when the theme changes.
/// -------------------------------------------------------

class ThemeModel extends ChangeNotifier {
  /// Start in light mode.
  ThemeMode _themeMode = ThemeMode.light;

  /// Public getter.
  ThemeMode get themeMode => _themeMode;

  /// Whether I'm currently in dark mode.
  bool get isDark => _themeMode == ThemeMode.dark;

  /// Toggle between light and dark.
  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
