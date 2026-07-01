import 'package:flutter/material.dart';
import 'package:boilerplate_riverpod/app/constants/app_constants.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double? fontSize;
  final Gradient gradient;
  final bool verticalGradient;

  const GradientText(
    this.text, {
    super.key,
    this.fontSize,
    this.gradient = AppColors.gradientColor,
    this.style,
    this.verticalGradient = false,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle =
        (style ??
                const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppConstants.fontFamily,
                ))
            .copyWith(fontSize: fontSize);

    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) {
        return gradient.createShader(
          verticalGradient
              ? Rect.fromLTWH(0, 0, bounds.width, bounds.height)
              : Rect.fromLTWH(0, 0, bounds.width, bounds.height),
        );
      },
      child: Text(text, style: textStyle),
    );
  }
}

class GradientBorderContainer extends StatelessWidget {
  const GradientBorderContainer({
    super.key,
    required this.child,
    this.borderWidth = 1.5,
    this.paddingAll = 5,
    this.padding,
    this.borderRadius = 12,
    this.backgroundColor = Colors.white,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderWidth;
  final double borderRadius;
  final double paddingAll;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(borderWidth),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: AppColors.gradientColor, // Your app gradient
      ),
      child: Container(
        padding: padding ?? EdgeInsets.all(paddingAll),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius - borderWidth),
        ),
        child: child,
      ),
    );
  }
}
