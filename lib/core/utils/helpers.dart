import 'package:flutter/material.dart';

class ResponsiveUtils {
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;
  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static bool isTablet(BuildContext context) => screenWidth(context) >= 600;

  static double rWidth(BuildContext context, double fraction) =>
      screenWidth(context) * fraction;
  static double rHeight(BuildContext context, double fraction) =>
      screenHeight(context) * fraction;

  static double rFont(BuildContext context, double base) {
    double scale =
        screenWidth(context) / 375.0; // Assuming 375 is base mobile width
    return base * (scale > 1.5 ? 1.5 : scale); // Cap scaling
  }
}
