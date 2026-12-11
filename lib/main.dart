import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/theme_service.dart';

final ValueNotifier<bool> themeNotifier = ValueNotifier<bool>(false);
final ThemeService _themeService = ThemeService();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  themeNotifier.value = await _themeService.loadIsDarkMode();
  runApp(const PokedexEcotecApp());
}

Future<void> toggleAppTheme(bool isDark) async {
  themeNotifier.value = isDark;
  await _themeService.saveIsDarkMode(isDark);
}

class PokedexEcotecApp extends StatelessWidget {
  const PokedexEcotecApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeNotifier,
      builder: (context, isDark, _) {
        return MaterialApp(
          title: 'Pokédex Ecotec',
          debugShowCheckedModeBanner: false,
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.red,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.red,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}