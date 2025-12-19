import 'package:flutter/material.dart';

import '../../app_constants/color_constants.dart';
import '../text_styles/text_styles.dart';

class AppUIUtils {
  static double get primaryRadius => 10;

  static BorderRadius get primaryBorderRadius =>
      BorderRadius.circular(primaryRadius);

  static BorderRadius get homeBorderRadius => BorderRadius.circular(12);

  static BorderRadius get textFieldBorderRadius => BorderRadius.circular(12);

  static BorderRadius get productClipRadius => BorderRadius.circular(12);

  static BorderRadius get productQtyContainerRadius => BorderRadius.circular(4);

  static BorderRadius get imageCornerRadius => BorderRadius.circular(5);

  static BorderRadius get productContainerRadius => BorderRadius.circular(26);

  static BorderRadius get loginBorderRadius => BorderRadius.circular(8);

  static double get productHeight => 170;

  static double get homeIconSize => 36;

  static double get homeScreenCardHeight => 120;

  static double get headerShadowElevation => 4;

  static double dropdownFontSize = TextStyles.k16FontSize;

  static double globalHorizontalPadding = 18;

  static double iconHeight = 22;
  static double iconWidth = 22;

  static double defaultHeight = 54;

  static double borderWidth = 1.5;

  static Color variantBGColor = kColorBlueShade1;

  static TextStyle globalTextStyle = TextStyles.kPrimaryRegular(
    fontSize: TextStyles.k16FontSize,
    colors: kColorBlack,
  );

  static TextStyle headerTextStyle = TextStyles.kPrimarySemiBold(
    fontSize: TextStyles.k16FontSize,
    colors: kColorBlack,
  );
}
