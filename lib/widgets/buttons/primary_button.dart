import 'package:flutter/material.dart';
import 'package:my_new_app/themes/app_colors.dart';
import 'package:my_new_app/themes/text_styles.dart';

/// A simple, reusable primary button used across the app.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final Color? color;
  final TextStyle? textStyle;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width,
    this.height,
    this.color,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final btn = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        minimumSize: Size(width ?? 230, height ?? 44),
      ),
      child: Text(label, style: textStyle ?? AppTextStyles.button(color: AppColors.onPrimary)),
    );

    if (width != null || height != null) {
      return SizedBox(width: width, height: height, child: btn);
    }

    return btn;
  }
}
