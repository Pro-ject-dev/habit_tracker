import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette (Violet/Purple based)
  static const Color primary = Color(0xFF6B4EFF);
  static const Color onPrimary = Colors.white;
  static const Color primaryContainer = Color(0xFFEADDFF);
  static const Color onPrimaryContainer = Color(0xFF21005D);

  // Secondary Palette (Emerald/Teal based for habits)
  static const Color secondary = Color(0xFF00D1C6);
  static const Color onSecondary = Colors.black;
  static const Color secondaryContainer = Color(0xFF6FF7EF);
  static const Color onSecondaryContainer = Color(0xFF00201E);

  // Backgrounds (Dark Mode First)
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color surfaceVariant = Color(0xFF2D2D2D);
  static const Color onBackground = Color(0xFFE6E1E5);
  static const Color onSurface = Color(0xFFE6E1E5);
  static const Color onSurfaceVariant = Color(0xFFCAC4D0);

  // Error
  static const Color error = Color(0xFFCF6679);
  static const Color onError = Colors.black;

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6B4EFF), Color(0xFF9E7BFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
