import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Primary Purple Palette ──
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5B52E0);
  static const Color primaryLight = Color(0xFF8B83FF);
  static const Color primarySurface = Color(0xFFE8E6FF);
  static const Color primaryGradientStart = Color(0xFF7B6FFF);
  static const Color primaryGradientEnd = Color(0xFF5A4FE0);

  // ── Secondary / Accent ──
  static const Color secondary = Color(0xFFFFD700);
  static const Color secondaryLight = Color(0xFFFFF3CD);

  // ── Status Colors ──
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // ── Light Mode ──
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF8F8FF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color dividerLight = Color(0xFFE0E0E0);

  // ── Dark Mode ──
  static const Color backgroundDark = Color(0xFF1A1A2E);
  static const Color surfaceDark = Color(0xFF16213E);
  static const Color cardDark = Color(0xFF1E2A45);
  static const Color dividerDark = Color(0xFF2A3A5C);

  // ── Text Colors ──
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textDarkPrimary = Color(0xFFF5F5F5);
  static const Color textDarkSecondary = Color(0xFFB0B0B0);

  // ── Gradients ──
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryGradientStart, primaryGradientEnd],
  );

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, primaryDark],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7B6FFF), Color(0xFF6C63FF), Color(0xFF5B52E0)],
  );
}
