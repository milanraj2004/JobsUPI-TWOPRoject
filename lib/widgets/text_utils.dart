import 'package:flutter/material.dart';

import '../app_constants/color_constants.dart';

class NormalText extends StatelessWidget {
  final double? size, lineHeight;
  final int? maxLine;
  final TextOverflow? textOverflow;
  final bool? softWarp;
  final Color? color;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final String text;
  final String? fontFamily;
  final TextDecoration? textDecoration;

  const NormalText({super.key,
    this.size,
    this.maxLine,
    this.lineHeight,
    this.textDecoration,
    this.textOverflow,
    this.softWarp,
    this.textAlign,
    this.color,
    this.fontFamily,
    this.fontWeight,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLine,
      softWrap: softWarp,
      overflow: textOverflow,
      style: TextStyle(
          height: lineHeight ?? 1.3,
          decoration: textDecoration,
          color: color ?? kColorTextColor,
          fontWeight: fontWeight ?? FontWeight.w400,
          fontFamily: fontFamily ?? "Poppins",
          fontSize: size ?? 16 + 5),
    );
  }
}

class HeadingText extends StatelessWidget {
  double? size, lineHeight;
  int? maxLine;
  TextOverflow? textOverflow;
  bool? softWarp;
  Color? color;
  TextAlign? textAlign;
  FontWeight? fontWeight;
  String text;
  String? fontFamily;
  TextDecoration? textDecoration;

  HeadingText({
    this.size,
    this.maxLine,
    this.lineHeight,
    this.textDecoration,
    this.textOverflow,
    this.softWarp,
    this.textAlign,
    this.color,
    this.fontFamily,
    this.fontWeight,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLine,
      softWrap: softWarp,
      overflow: textOverflow,
      style: TextStyle(
          height: lineHeight ?? 1.3,
          decoration: textDecoration,
          color: color ?? kColorTextColor,
          fontWeight: fontWeight ?? FontWeight.w700,
          fontFamily: fontFamily ?? "Poppins",
          fontSize: size ?? 20),
    );
  }
}
