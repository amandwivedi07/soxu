import 'package:flutter/material.dart';

class AppTextStyles {
  static const double _defaultFontSize = 14.0;
  static const FontWeight _defaultFontWeight = FontWeight.w500;
  static const double _letterSpacing = 0.25;

  static TextStyle custom({
    double fontSize = _defaultFontSize,
    FontWeight fontWeight = _defaultFontWeight,
    required Color color,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: _letterSpacing,
      fontFamily: 'Poppins',
      color: color,
    );
  }

  // static TextStyle customSize(double fontSize, Color color) {
  //   return custom(fontSize: fontSize, color: color);
  // }

  // static TextStyle customWeight(FontWeight fontWeight, Color color) {
  //   return custom(fontWeight: fontWeight, color: color);
  // }

  // static TextStyle customSizeWeight(
  //     double fontSize, FontWeight fontWeight, Color color) {
  //   return custom(fontSize: fontSize, fontWeight: fontWeight, color: color);
  // }
}
