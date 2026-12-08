import 'package:expense_tracker/widgets/expenses.dart';
import 'package:flutter/material.dart';

final kColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 96, 59, 181),
);
final kDarkColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: const Color.fromARGB(255, 5, 99, 125),
);

ThemeData buildTheme(ColorScheme scheme) {
  final base = ThemeData(colorScheme: scheme, brightness: scheme.brightness);
  return base.copyWith(
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: scheme.onPrimaryContainer,
      foregroundColor: scheme.primaryContainer,
    ),
    cardTheme: base.cardTheme.copyWith(
      color: scheme.secondaryContainer,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
      ),
    ),
    textTheme: base.textTheme.copyWith(
      titleLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: scheme.onSecondaryContainer,
        fontSize: 14,
      ),
    ),
  );
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildTheme(kColorScheme),
      darkTheme: buildTheme(kDarkColorScheme),
      themeMode: ThemeMode.system,
      home: const Expenses(),
    );
  }
}
