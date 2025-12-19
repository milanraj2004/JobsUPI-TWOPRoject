
import 'package:flutter/material.dart';

import '../app_constants/color_constants.dart';
import '../utils/app_widgets/app_text.dart';

class AppButton extends StatelessWidget {
  String text = "";
  VoidCallback click;
  Color? backgroundColor;
  Color? textColor;
  double? fontSize;
  final int debounceDuration = 800; // debounce duration in milliseconds

  AppButton(
    this.text,
    this.click, {
    super.key,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      height: 48,
      child: ElevatedButton(
        onPressed: click,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: AppTextBold(
          text: text,
          color: textColor ?? kColorWhite,
          fontSize: fontSize ?? 14,
        ),
      ),
    );
  }
}
