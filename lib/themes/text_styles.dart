import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized text styles using Google Fonts.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle heading({Color? color}) => GoogleFonts.interTight(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: color ?? Colors.black,
      );

  static TextStyle subtitle({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        color: color ?? Colors.black54,
      );

  static TextStyle button({Color? color}) => GoogleFonts.interTight(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color ?? Colors.white,
      );

  static TextStyle body({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        color: color ?? Colors.black,
      );
}
