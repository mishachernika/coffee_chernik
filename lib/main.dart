import 'package:material_ui/material_ui.dart';

import 'screens/menu_screen.dart';

void main() => runApp(const CoffeeApp());

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Кав’ярня «Зерно»',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6D4C41)),
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFFFFBF8),
      cardTheme: const CardThemeData(
        margin: EdgeInsets.zero,
        elevation: 1,
        surfaceTintColor: Colors.white,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    ),
    home: const MenuScreen(),
  );
}
