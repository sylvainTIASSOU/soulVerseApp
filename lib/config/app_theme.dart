import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:soul_verse_app/config/app_colors.dart';

class AppTheme {
  // 🌞 Thème clair
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: AppColors.primarySwatch,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.backgroundLight,

    // ✅ Configuration des polices avec Google Fonts
    textTheme: TextTheme(
      // Titres principals - Montserrat
      displayLarge: GoogleFonts.ptSerif(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      displayMedium: GoogleFonts.ptSerif(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      displaySmall: GoogleFonts.ptSerif(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),

      // Titres secondaires - Poppins
      headlineLarge: GoogleFonts.ptSerif(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      headlineMedium: GoogleFonts.ptSerif(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      headlineSmall: GoogleFonts.ptSerif(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),

      // Corps de texte - Inter
      bodyLarge: GoogleFonts.ptSerif(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: Colors.black,
      ),
      bodyMedium: GoogleFonts.ptSerif(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: Colors.black,
      ),
      bodySmall: GoogleFonts.ptSerif(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: Colors.grey[600],
      ),

      // Labels et boutons - ptSerif
      labelLarge: GoogleFonts.ptSerif(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      labelMedium: GoogleFonts.ptSerif(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      labelSmall: GoogleFonts.ptSerif(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: Colors.grey[600],
      ),
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      titleTextStyle: GoogleFonts.ptSerif(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: const IconThemeData(color: Colors.black),
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        // Keep a comfortable height without requesting infinite width
        minimumSize: const Size(64, 50),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        textStyle: GoogleFonts.ptSerif(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: const Color.fromARGB(255, 232, 232, 232),
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.alert, width: 2),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      hintStyle: GoogleFonts.ptSerif(color: Colors.grey, fontSize: 14),
      labelStyle: GoogleFonts.ptSerif(color: Colors.grey[700], fontSize: 14),
    ),

    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      error: AppColors.alert,
    ),
  );
}
