import 'package:flutter/material.dart';

/// App color palette for Farg'ona Wedding app
/// Contains all application colors following Material Design principles
class AppColors {
  AppColors._();

  // Primary Colors - Wedding theme (Gold/Rose)
  static const Color primary = Color(0xFFD4A574);
  static const Color primaryDark = Color(0xFFB8956A);
  static const Color primaryLight = Color(0xFFE8C9A0);

  // Secondary Colors
  static const Color secondary = Color(0xFF8B4513);
  static const Color secondaryLight = Color(0xFFA0522D);

  // Accent Colors
  static const Color accent = Color(0xFFFFD700);
  static const Color accentLight = Color(0xFFFFE44D);

  // Background Colors
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFDF9);

  // Text Colors
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);

  // Booking Status Colors
  static const Color statusPending = Color(0xFFFF9800);
  static const Color statusConfirmed = Color(0xFF4CAF50);
  static const Color statusCancelled = Color(0xFFE53935);

  // Rating Colors
  static const Color ratingStar = Color(0xFFFFB300);
  static const Color ratingStarEmpty = Color(0xFFE0E0E0);

  // Divider & Border Colors
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFBDBDBD);

  // Shimmer Colors
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  // Overlay Colors
  static const Color overlay = Color(0x80000000);
  static const Color shadow = Color(0x1A000000);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color darkSurface = Color(0xFF2D2D2D);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);
}
