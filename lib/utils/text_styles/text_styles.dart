import 'package:flutter/material.dart';

import '../../app_constants/color_constants.dart';

class Font {
  static const HelveticaNeue = "HelveticaNeue";
  static const HelveticaNeueMedium = "HelveticaNeueMedium";
  static const HelveticaNeueBold = "HelveticaNeueBold";
  static const uxum = "uxum";
}

class TextStyles {
  static const double k8FontSize = 8;
  static const double k10FontSize = 10;
  static const double k12FontSize = 12;
  static const double k14FontSize = 14;
  static const double k16FontSize = 16;

  static const double k18FontSize = 18;
  static const double k20FontSize = 20;
  static const double k22FontSize = 22;

  static const double k24FontSize = 24;
  static const double k26FontSize = 26;
  static const double k28FontSize = 28;

  static const double k30FontSize = 30;
  static const double k32FontSize = 32;
  static const double k34FontSize = 34;
  static const double k36FontSize = 36;

  static TextStyle kPrimaryRegular({
    double fontSize = k14FontSize,
    Color colors = kColorTextColor,
    TextDecoration? decoration,
    TextAlign? align,
    TextOverflow overflow = TextOverflow.ellipsis,
    FontWeight fontWeight = FontWeight.w400,
    String fontFamily = Font.HelveticaNeue,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: colors,
      overflow: overflow,
      decoration: decoration,
      fontWeight: fontWeight,
      fontFamily: fontFamily,
    );
  }

  static TextStyle kPrimaryThin({
    double fontSize = k14FontSize,
    Color colors = kColorTextColor,
    TextDecoration? decoration,
    TextAlign? align,
    TextOverflow overflow = TextOverflow.ellipsis,
    FontWeight fontWeight = FontWeight.w300,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: colors,
      overflow: overflow,
      decoration: decoration,
      fontWeight: fontWeight,
      fontFamily: Font.HelveticaNeue,
    );
  }

  static TextStyle kPrimaryMedium({
    double fontSize = k14FontSize,
    Color colors = kColorTextColor,
    FontWeight fontWeight = FontWeight.w500,
    double? lineHeight,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: colors,
      fontWeight: fontWeight,
      fontFamily: Font.HelveticaNeueMedium,
      height: lineHeight
    );
  }

  static TextStyle kPrimarySemiBold({
    double fontSize = k14FontSize,
    Color colors = kColorTextColor,
    TextOverflow overflow = TextOverflow.ellipsis,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: colors,
      overflow: overflow,
      fontWeight: fontWeight,
      fontFamily: Font.HelveticaNeue,
    );
  }

  static TextStyle kPrimaryBold({
    double fontSize = k36FontSize,
    Color colors = kColorTextColor,
    TextAlign? align,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: colors,
      fontWeight: fontWeight,
      fontFamily: Font.HelveticaNeueBold,
    );
  }
}
