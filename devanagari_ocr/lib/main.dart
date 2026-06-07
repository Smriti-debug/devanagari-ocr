import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const DevanagariOCRApp());
}

class DevanagariOCRApp extends StatefulWidget {
  const DevanagariOCRApp({super.key});

  static _DevanagariOCRAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_DevanagariOCRAppState>();

  @override
  State<DevanagariOCRApp> createState() => _DevanagariOCRAppState();
}

class _DevanagariOCRAppState extends State<DevanagariOCRApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Devanagari OCR',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
