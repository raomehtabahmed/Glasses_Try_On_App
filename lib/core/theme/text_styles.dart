import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle _base(
    BuildContext context, {
    required double fontSize,
    required FontWeight weight,
    Color? color,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: weight,
      color: color ?? Theme.of(context).colorScheme.onSurface,
    );
  }

  static TextStyle displayLarge(BuildContext context) =>
      _base(context, fontSize: 32, weight: FontWeight.bold);
  static TextStyle displayMedium(BuildContext context) =>
      _base(context, fontSize: 28, weight: FontWeight.bold);
  static TextStyle displaySmall(BuildContext context) =>
      _base(context, fontSize: 24, weight: FontWeight.bold);
  static TextStyle headlineLarge(BuildContext context) =>
      _base(context, fontSize: 22, weight: FontWeight.w600);
  static TextStyle headlineMedium(BuildContext context) =>
      _base(context, fontSize: 20, weight: FontWeight.w600);
  static TextStyle headlineSmall(BuildContext context) =>
      _base(context, fontSize: 18, weight: FontWeight.w600);
  static TextStyle titleLarge(BuildContext context) =>
      _base(context, fontSize: 16, weight: FontWeight.w600);
  static TextStyle titleMedium(BuildContext context) =>
      _base(context, fontSize: 14, weight: FontWeight.w500);
  static TextStyle titleSmall(BuildContext context) =>
      _base(context, fontSize: 12, weight: FontWeight.w500);
  static TextStyle bodyLarge(BuildContext context) =>
      _base(context, fontSize: 16, weight: FontWeight.normal);
  static TextStyle bodyMedium(BuildContext context) =>
      _base(context, fontSize: 14, weight: FontWeight.normal);
  static TextStyle bodySmall(BuildContext context) =>
      _base(context, fontSize: 12, weight: FontWeight.normal);
  static TextStyle labelLarge(BuildContext context) =>
      _base(context, fontSize: 14, weight: FontWeight.w500);
  static TextStyle labelMedium(BuildContext context) =>
      _base(context, fontSize: 12, weight: FontWeight.w500);
  static TextStyle labelSmall(BuildContext context) =>
      _base(context, fontSize: 10, weight: FontWeight.w500);

  static TextStyle priceTag(BuildContext context) =>
      _base(context, fontSize: 18, weight: FontWeight.bold, color: AppColors.secondary);
  static TextStyle priceStrike(BuildContext context) =>
      _base(context, fontSize: 14, weight: FontWeight.normal, color: Colors.grey)
          .copyWith(decoration: TextDecoration.lineThrough);
}
