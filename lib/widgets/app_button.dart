import 'package:flutter/material.dart';

import '../utils/app_style.dart';

enum ButtonStyleType { filled, outlined }

class AppButton extends StatelessWidget {
  const AppButton.filled({
    super.key,
    required this.onPressed,
    this.label = "",
    this.labelWidget,
    this.style = ButtonStyleType.filled,
    this.backgroundColor = AppColorStyle.primary,
    this.width,
    this.sideWidth,
    this.height = 44.0,
    this.borderRadius = 8.0,
    this.icon,
    this.suffixIcon,
    this.disabled = false,
    this.fontSize = 18.0,
    this.textStyle,
    this.sideColor,
    this.overlayColor,
  });

  const AppButton.outlined({
    super.key,
    required this.onPressed,
    this.label = "",
    this.labelWidget,
    this.style = ButtonStyleType.outlined,
    this.backgroundColor = Colors.transparent,
    this.width,
    this.sideWidth,
    this.height = 44.0,
    this.borderRadius = 8.0,
    this.icon,
    this.suffixIcon,
    this.disabled = false,
    this.fontSize = 18.0,
    this.textStyle,
    this.sideColor,
    this.overlayColor,
  });

  final Function() onPressed;
  final String label;
  final Widget? labelWidget;
  final ButtonStyleType style;
  final Color backgroundColor;
  final double? width, sideWidth;
  final double height;
  final double borderRadius;
  final Widget? icon;
  final Widget? suffixIcon;
  final bool disabled;
  final double fontSize;
  final TextStyle? textStyle;
  final Color? sideColor, overlayColor;

  Widget _buildButtonContent(Color textColor) {
    return labelWidget ??
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) icon!,
            if (icon != null && label.isNotEmpty)
              const SizedBox(width: 5.0),
            if (label.isNotEmpty)
              Text(
                label,
                style: textStyle ?? AppTextStyle.semiBold16.copyWith(color: textColor),
              ),
            if (suffixIcon != null && label.isNotEmpty)
              const SizedBox(width: 5.0),
            if (suffixIcon != null) suffixIcon!,
          ],
        );
  }

  @override
  Widget build(BuildContext context) {
    final buttonChild = _buildButtonContent(
      style == ButtonStyleType.filled ? Colors.white : Colors.black,
    );


    final baseButton = SizedBox(
      width: width,
      height: height,
      child: style == ButtonStyleType.filled
        ? ElevatedButton(
            onPressed: disabled ? null : onPressed,
            style: ElevatedButton.styleFrom(
              disabledBackgroundColor: AppColorStyle.purple600,
              backgroundColor: backgroundColor,
              shadowColor: Colors.transparent,
              overlayColor: overlayColor ?? AppColorStyle.purple600,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
            child: buttonChild,
          )
        : OutlinedButton(
            onPressed: disabled ? null : onPressed,
            style: OutlinedButton.styleFrom(
              disabledBackgroundColor: Colors.grey,
              backgroundColor: backgroundColor,
              overlayColor: overlayColor ?? AppColorStyle.purple600,
              side: BorderSide(
                color: disabled
                    ? Colors.grey
                    : sideColor ?? AppColorStyle.buttonBackgroundPrimary,
                width: sideWidth ?? 2.0,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
            child: buttonChild,
          )
    );

    return baseButton;
  }
}
