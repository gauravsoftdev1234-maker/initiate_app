import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

enum ButtonVariant { primary, secondary, outlined }

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool isLoading;
  final ButtonVariant variant;
  final Color? customColor;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.prefixIcon,
    this.suffixIcon,
    this.isLoading = false,
    this.variant = ButtonVariant.primary,
    this.customColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = _getBackgroundColor();
    final Color textColor = _getTextColor();
    final Color borderColor = _getBorderColor();

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: borderColor,
            width: variant == ButtonVariant.outlined ? 2 : 0,
          ),
        ),
        elevation: variant == ButtonVariant.primary ? 8 : 0,
        shadowColor: variant == ButtonVariant.primary
            ? AppColors.primary.withOpacity(0.3)
            : Colors.transparent,
      ),
      child: isLoading
          ? SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation(textColor),
        ),
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (prefixIcon != null) ...[
            Icon(prefixIcon, size: 20),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ),
          if (suffixIcon != null) ...[
            const SizedBox(width: 12),
            Icon(suffixIcon, size: 20),
          ],
        ],
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (variant) {
      case ButtonVariant.primary:
        return customColor ?? AppColors.primary;
      case ButtonVariant.secondary:
        return AppColors.surface;
      case ButtonVariant.outlined:
        return Colors.transparent;
    }
  }

  Color _getTextColor() {
    switch (variant) {
      case ButtonVariant.primary:
        return Colors.white;
      case ButtonVariant.secondary:
        return AppColors.textPrimary;
      case ButtonVariant.outlined:
        return customColor ?? AppColors.primary;
    }
  }

  Color _getBorderColor() {
    switch (variant) {
      case ButtonVariant.primary:
      case ButtonVariant.secondary:
        return Colors.transparent;
      case ButtonVariant.outlined:
        return customColor ?? AppColors.primary;
    }
  }
}