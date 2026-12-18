import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  // Spacing 
  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutterMd = 12.0;
  static const double cardPad = 16.0;
  static const double gutterLg = 16.0;
  static const double pageMargin = 16.0;
  static const double sectionGap = 20.0;
  static const double gutterXl = 24.0;

  // Border Radius 
  static const double radiusSm = 6.0;
  static const double radiusDefault = 10.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusFull = 9999.0;

  // Common BorderRadius Helpers
  static BorderRadius get borderRadiusSm => BorderRadius.circular(radiusSm);
  static BorderRadius get borderRadiusDefault =>
      BorderRadius.circular(radiusDefault);
  static BorderRadius get borderRadiusMd => BorderRadius.circular(radiusMd);
  static BorderRadius get borderRadiusLg => BorderRadius.circular(radiusLg);
  static BorderRadius get borderRadiusXl => BorderRadius.circular(radiusXl);
  static BorderRadius get borderRadiusFull => BorderRadius.circular(radiusFull);
}
