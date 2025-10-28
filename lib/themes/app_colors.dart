import 'package:flutter/material.dart';

/// Centralized application colors.
/// Use `AppColors` everywhere instead of `Colors.*` magic values.
class AppColors {
  AppColors._();

  static const Color primary = Colors.orangeAccent;
  static const Color onPrimary = Colors.white;
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF000000);
  static const Color card = Colors.white;
  static const Color accent = Colors.orangeAccent;
  static const Color outline = Colors.grey;
  static const Color error = Colors.redAccent;
}
