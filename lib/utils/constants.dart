import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primaryGold = Color(0xFFFFD700);
  static const Color primarySilver = Color(0xFFC0C0C0);
  static const Color background = Color(0xFF1A1A1A);
  static const Color surface = Color(0xFF2C2C2C);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color accentBlue = Color(0xFF2196F3);
}

class AppTextStyles {
  static TextStyle get header => GoogleFonts.playfairDisplay(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      );

  static TextStyle get priceLarge => GoogleFonts.lato(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryGold,
      );

  static TextStyle get priceLabel => GoogleFonts.lato(
        fontSize: 16,
        color: AppColors.textSecondary,
      );

  static TextStyle get body => GoogleFonts.lato(
        fontSize: 14,
        color: AppColors.textPrimary,
      );
}

class AdminCredentials {
  static const String id = "admin";
  static const String password = "password123";
}
