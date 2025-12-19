
import 'package:flutter/material.dart';

import '../app_constants/color_constants.dart';
import '../utils/app_widgets/app_text.dart';

class BorderButton extends StatelessWidget {
  final VoidCallback click;
  final String text;
  Color? color = kColorPrimary;
  bool? wrapContent = false;
  double? fontSize;

  BorderButton(
    this.text,
    this.click, {
    super.key,
    this.color = kColorPrimary,
    this.wrapContent,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      height: 48,
      child: OutlinedButton(
        onPressed: click,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: BorderSide(width: 1, color: color ?? kColorBorderGray),
          overlayColor: Colors.white,
        ),
        child: AppText(
          text: text,
          fontSize: fontSize ?? 14,
          color: color ?? Colors.white,
        ),
      ),
    );
  }
}
