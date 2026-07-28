import 'package:flutter/material.dart';

/// Zen Mart Pro — Blue-Green Design System
/// Centralized color palette for Light and Dark themes.
class AppColors {
  AppColors._();

  // ---------------- LIGHT PALETTE ----------------
  static const Color primary = Color(0xFF1E88E5);
  static const Color primaryDark = Color(0xFF1565C0);
  static const Color secondary = Color(0xFF2ECC71);
  static const Color accent = Color(0xFF00BCD4);

  static const Color backgroundLight = Color(0xFFF5F7FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);

  static const Color textPrimaryLight = Color(0xFF1F2937);
  static const Color textSecondaryLight = Color(0xFF6B7280);

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF39C12);
  static const Color error = Color(0xFFE53935);

  // ---------------- DARK PALETTE ----------------
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color cardDark = Color(0xFF334155);

  // Primary/Secondary stay consistent across themes for brand identity
  static const Color primaryOnDark = Color(0xFF1E88E5);
  static const Color secondaryOnDark = Color(0xFF2ECC71);

  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);

  // ---------------- SHARED GRADIENTS ----------------
  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
