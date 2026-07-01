import 'package:flutter/material.dart';

/// [primary] green Color
/// [secondary] blue Color
abstract final class AppColors {
  static const Color primary = Color(0xFF006C34);
  static const Color primaryGreen = Color(0xFF338B26);
  static const Color secondary = Color(0xFF004F9D);
  static const Color orangePrimary = Color(0xFFF48B05);
  static const Color yellow = Color(0xFFFFDF3D);
  static const Color bodyBackground = Color(0xFFfbfffe);
  static const Color primaryLight = Color(0xFFD9EAE0);
  static const Color white = Color(0xffFFFFFF);
  static const Color greyText = Color(0xff6B7280);
  static const Color black = Color(0xff000000);
  static const Color offSecondary = Color(0xffE3F1FF);
  static const Color textFieldHintTextColor = Color(0xff747474);
  static const Color darkRed = Color(0xffD52428);
  static const Color lightBlackColor = Color(0xff4C4C4C);
  static const Color transparent = Colors.transparent;
  static const Color red = Colors.red;

  static const Gradient gradientColor = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      secondary, // Blue
      primary, // Green
    ],
  );
}
