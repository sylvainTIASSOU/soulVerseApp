import 'package:flutter/material.dart';

class AppColors {
  // 🌞 Couleurs principales
  static const Color primary = Color(0xFF1745cf); // Rose principal
  static const Color backgroundLight = Color(0xFFf6f6f8); // Fond clair
  static const Color accent = Color(0xFFFFD8E4); // Accent rose clair
  static const Color alert = Color(0xFFED3500); // Rouge alerte

  // 🌚 Couleurs mode sombre
  static const Color backgroundDark = Color.fromARGB(200, 18, 18, 18);
  static const Color surfaceDark = Color.fromARGB(213, 30, 30, 30);
  static const Color textLight = Color(0xFFFFFFFF);

  // ✅ MaterialColor pour l'appli (utile pour les widgets Flutter)
  static const MaterialColor primarySwatch = MaterialColor(
    0xFF1745cf,
    <int, Color>{
      50: Color(0xFFFEE7F0),
      100: Color(0xFFFCC4DA),
      200: Color(0xFFF99DC2),
      300: Color(0xFFF675AA),
      400: Color(0xFFF45897),
      500: Color(0xFFF91459), // couleur principale
      600: Color(0xFFEE1251),
      700: Color(0xFFE40F47),
      800: Color(0xFFDA0C3D),
      900: Color(0xFFCA062B),
    },
  );
}
