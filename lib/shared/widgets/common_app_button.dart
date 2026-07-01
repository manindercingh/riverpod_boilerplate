import 'package:flutter/material.dart';
import 'package:boilerplate_riverpod/app/constants/app_constants.dart';
import 'package:boilerplate_riverpod/app/constants/assets.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:lottie/lottie.dart';

class CommonButton extends StatelessWidget {
  final String text;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final double? radius;
  final bool? showBGColor;
  final Color? buttonColor, backgroundColor;
  final Color? textColor;
  final Widget? iconWithText;
  final bool isDisable, isLoading;
  final void Function()? onTap;
  final TextStyle? style;
  final bool isGradientColor;

  const CommonButton({
    super.key,
    required this.text,
    this.isGradientColor = true,
    required this.onTap,
    this.width,
    this.backgroundColor,
    this.iconWithText,
    this.padding,
    this.buttonColor,
    this.radius,
    this.showBGColor,
    this.textColor,
    this.isDisable = false,
    this.height,
    this.isLoading = false,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isDisable != true) {
          if (!isLoading) {
            onTap!();
          }
        }
      },
      // onTap: onTap?.call,
      child: Padding(
        padding: padding ?? const EdgeInsets.all(0),
        child: Container(
          alignment: Alignment.center,
          // padding: padding,
          height: height ?? 60,
          width: width ?? width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius ?? 12),
            gradient: isGradientColor
                ? AppColors.gradientColor
                : LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      backgroundColor ?? AppColors.secondary,
                      backgroundColor ?? AppColors.secondary,
                    ],
                  ),
            boxShadow: [
              BoxShadow(
                color: Colors.orangeAccent.withValues(alpha: 0.4),
                spreadRadius: 2,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: isLoading
                ? LottieBuilder.asset(Assets.buttonLoader, height: 20)
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    textDirection: TextDirection.ltr,
                    children: [
                      if (iconWithText != null) iconWithText!,
                      Text(
                        text,
                        style:
                            style ??
                            context.appTextTheme.bodyMedium?.copyWith(
                              fontFamily: AppConstants.fontFamily,
                              color: textColor ?? AppColors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
