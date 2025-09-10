import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Game title (screens & winner text)
  static TextStyle gameTitle = GoogleFonts.orbitron(
    fontSize: 28,
    color: AppColors.accent,
    fontWeight: FontWeight.bold,
  );

  // Board X/O text
  static TextStyle boardCell = GoogleFonts.orbitron(
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    shadows: [
      Shadow(
        blurRadius: 8,
        color: Colors.purpleAccent,
        offset: Offset(0, 0),
      ),
    ],
  );

  // Button text
  static TextStyle button = GoogleFonts.orbitron(
    fontSize: 16,
    color: Colors.white,
    fontWeight: FontWeight.w600,
  );

  // Body / smaller texts
  static TextStyle body = GoogleFonts.orbitron(
    fontSize: 14,
    color: Colors.white70,
  );
}
