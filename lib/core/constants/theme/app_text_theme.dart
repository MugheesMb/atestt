import 'package:flutter/material.dart';

// Define a method for responsive text sizes
double responsiveFontSize(BuildContext context, double webSize,
    double tabletSize, double mobileSize) {
  double width = MediaQuery.of(context).size.width;
  if (width < 600) {
    return mobileSize; // Mobile size
  } else if (width < 1200) {
    return tabletSize; // Tablet size
  } else {
    return webSize; // Web size
  }
}

// Define your custom text theme
class CustomTextTheme {
  static TextTheme getTextTheme(BuildContext context) {
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: responsiveFontSize(
            context, 60, 30, 24), // Responsive sizes for headline1
      ),
      displayMedium: TextStyle(
        fontSize: responsiveFontSize(
            context, 30, 20, 20), // Responsive sizes for bodyText1
        color: Colors.black,
      ),
      displaySmall: TextStyle(
        fontSize: responsiveFontSize(
            context, 12, 14, 16), // Responsive sizes for bodyText2
        color: Colors.black,
      ),
      headlineLarge: TextStyle(
        fontSize: responsiveFontSize(
            context, 24, 20, 18), // Responsive sizes for bodyText2
        color: Colors.black,
      ),
      headlineMedium: TextStyle(
        fontSize: responsiveFontSize(
            context, 20, 18, 16), // Responsive sizes for bodyText2
        color: Colors.black,
      ),
      headlineSmall: TextStyle(
        fontSize: responsiveFontSize(
            context, 18, 16, 14), // Responsive sizes for bodyText2
        color: Colors.black,
      ),
      bodyLarge: TextStyle(
        fontSize: responsiveFontSize(
            context, 18, 16, 14), // Responsive sizes for bodyText2
        color: Colors.black,
      ),
      bodyMedium: TextStyle(
        fontSize: responsiveFontSize(
            context, 16, 14, 12), // Responsive sizes for bodyText2
        color: Colors.black,
      ),
      bodySmall: TextStyle(
        fontSize: responsiveFontSize(
            context, 14, 12, 10), // Responsive sizes for bodyText2
        color: Colors.black,
      ),
    );
  }
}
