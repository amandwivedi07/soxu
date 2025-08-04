import 'package:flutter/material.dart';
import 'package:soxu/utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double elevation;
  final BorderSide borderSide;
  final Widget? icon;
  final double height;

  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.fontSize = 16.0,
    this.borderRadius = 8.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    this.elevation = 2.0,
    this.borderSide = BorderSide.none,
    this.icon,
    this.height = 48.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          padding: padding,
          elevation: elevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: borderSide,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              icon!,
              const SizedBox(width: 8),
            ],
            Text(
              title,
              style: TextStyle(fontSize: fontSize),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomFloatingActionButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isDisabled;

  const CustomFloatingActionButton({
    super.key,
    required this.onPressed,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          color: isDisabled ? AppColors.lightGreyColor : AppColors.primaryColor,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
            child: GestureDetector(
          onTap: onPressed,
          child: Icon(
            Icons.arrow_forward_ios,
            color:
                isDisabled ? AppColors.buttonGreyColor : AppColors.whiteColor,
            size: 24,
          ),
        )));
  }
}
