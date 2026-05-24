import 'package:flutter/material.dart';
import 'screens/landing_page.dart';

void main() {
  runApp(const TripTipApp());
}

class TripTipApp extends StatefulWidget {
  const TripTipApp({super.key});

  static _TripTipAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_TripTipAppState>()!;

  @override
  State<TripTipApp> createState() => _TripTipAppState();
}

class _TripTipAppState extends State<TripTipApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TripTip',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const LandingPage(),
    );
  }
}

class AppTheme {
  static const Color primaryColor = Color(0xFF3D5A5C); // Deep Oceanic / Sage Teal
  static const Color accentColor = Color(0xFFFF7F50);  // Warm Sunrise Coral
  static const Color backgroundLight = Color(0xFFFAF9F9); // Crisp Light Mode Surface
  static const Color backgroundDark = Color(0xFF121212);  // Rich Slate Dark Mode Surface

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundLight,
      fontFamily: 'Outfit',
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
        primary: primaryColor,
        secondary: accentColor,
        surface: backgroundLight,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w700, color: primaryColor),
        displayMedium: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: primaryColor),
        displaySmall: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: primaryColor),
        headlineMedium: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: primaryColor),
        titleLarge: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: primaryColor),
        bodyLarge: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w400, color: Colors.black87),
        bodyMedium: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w400, color: Colors.black87),
      ),
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: Colors.white,
      scaffoldBackgroundColor: backgroundDark,
      fontFamily: 'Outfit',
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.dark,
        primary: Colors.white,
        secondary: accentColor,
        surface: const Color(0xFF1E2020),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w700, color: Colors.white),
        displayMedium: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: Colors.white),
        displaySmall: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: Colors.white),
        headlineMedium: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: Colors.white),
        titleLarge: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w600, color: Colors.white),
        bodyLarge: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w400, color: Colors.white70),
        bodyMedium: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w400, color: Colors.white70),
      ),
      cardTheme: CardTheme(
        color: const Color(0xFF1E2020),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}
