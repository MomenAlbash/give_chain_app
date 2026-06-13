import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({
    super.key,
    this.borderRadius,
    this.horizantalPadding,
    required this.textColor,
    this.verticalPadding,
    this.buttonWidth,
    this.buttonHeight,
    required this.onPressed,
    this.backgroundColor,
    required this.buttonText,
  });
  final double? borderRadius;
  final double? horizantalPadding;
  final double? verticalPadding;
  final double? buttonWidth;
  final double? buttonHeight;
  final String buttonText;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 16),
          ),
        ),
        padding: WidgetStateProperty.all<EdgeInsets>(
          EdgeInsets.symmetric(vertical: verticalPadding ?? 14),
        ),
        backgroundColor: WidgetStateProperty.all(
          backgroundColor ?? Colors.white,
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: WidgetStateProperty.all(
          Size(buttonWidth ?? double.maxFinite, buttonHeight ?? 50),
        ),
      ),
      child: Text(buttonText, style: TextStyle(color: textColor)),
    );
  }
}
