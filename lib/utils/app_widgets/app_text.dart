import 'package:flutter/material.dart';


import '../../app_constants/color_constants.dart';
import '../text_styles/text_styles.dart';

class AppText extends StatelessWidget {
  const AppText({
    required this.text,
    super.key,
    this.style,
    this.align,
    this.fontSize,
    this.color,
    this.overflow,
    this.maxLines,
    this.softWrap,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? align;
  final double? fontSize;
  final Color? color;
  final bool? softWrap;

  final TextOverflow? overflow;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      softWrap: softWrap,
      // style: style ?? Theme.of(context).textTheme.labelMedium,
      style:
          style ??
          TextStyles.kPrimaryRegular(
            colors: color ?? kColorJetBlack,
            fontSize: fontSize ?? TextStyles.k14FontSize,
          ),
      textAlign: align,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}

class AppTextMedium extends StatelessWidget {
  const AppTextMedium({
    required this.text,
    super.key,
    this.style,
    this.align,
    this.fontSize,
    this.color,
    this.overflow,
    this.maxLines,
    this.lineHeight,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? align;
  final Color? color;
  final double? fontSize;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? lineHeight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      // style: style ?? Theme.of(context).textTheme.labelMedium,
      style:
          style ??
          TextStyles.kPrimaryMedium(
            fontSize: fontSize ?? 14,
            colors: color ?? kColorTextColor,
            lineHeight: lineHeight,
          ),
      textAlign: align,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}

class AppTextSemiBold extends StatelessWidget {
  const AppTextSemiBold({
    required this.text,
    super.key,
    this.style,
    this.align,
    this.fontSize,
    this.color,
    this.overflow,
    this.maxLines,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? align;
  final double? fontSize;
  final Color? color;
  final TextOverflow? overflow;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      // style: style ?? Theme.of(context).textTheme.labelMedium,
      style:
          style ??
          TextStyles.kPrimarySemiBold(
            fontSize: fontSize ?? 14,
            colors: color ?? kColorTextColor,
          ),
      textAlign: align,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}

class AppTextBold extends StatelessWidget {
  const AppTextBold({
    required this.text,
    super.key,
    this.style,
    this.align,
    this.fontSize,
    this.color,
    this.overflow,
    this.maxLines,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? align;
  final double? fontSize;
  final Color? color;
  final TextOverflow? overflow;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      // style: style ?? Theme.of(context).textTheme.labelMedium,
      style:
          style ??
          TextStyles.kPrimaryBold(
            fontSize: fontSize ?? 14,
            colors: color ?? kColorTextColor,
          ),
      textAlign: align,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}
