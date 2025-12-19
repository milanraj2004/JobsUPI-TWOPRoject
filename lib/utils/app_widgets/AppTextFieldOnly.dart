
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app_constants/color_constants.dart';
import '../text_styles/text_styles.dart';
import '../ui/app_ui_utils.dart';
import 'app_text.dart';

class AppTextFieldOnly extends StatelessWidget {
  const AppTextFieldOnly({
    super.key,
    this.controller,
    this.onChanged,
    this.validator,
    this.value,
    this.hintText,
    this.maxLength,
    this.textInputType,
    this.textInputAction,
    this.error,
    this.inputFormatters,
    this.maxLines,
    this.minLines,
    this.prefix,
    this.suffix,
    this.showCounter = false,
    this.labelText,
    this.labelStyle,
    this.textStyle,
    this.floatingLabelStyle,
    this.readOnly = false,
    this.onTap,
    this.fieldTitle,
    this.isRequired = false,
    this.exText,
    this.expands = false,
    this.fillColor,
    this.padding = const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 16, // 8
    ),
    this.focusNode,
    this.obscureText = false,
    this.forProfile = false,
    this.inputBorderRadius,
    this.floatingLabelBehavior,
  });

  final TextEditingController? controller;
  final void Function(String value)? onChanged;
  final String? Function(String? value)? validator;
  final String? value;
  final bool expands;
  final String? hintText;
  final int? maxLength;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool? error;
  final int? maxLines;
  final int? minLines;
  final Widget? prefix;
  final Widget? suffix;
  final bool showCounter;
  final String? labelText;
  final TextStyle? labelStyle;
  final TextStyle? textStyle;
  final TextStyle? floatingLabelStyle;
  final bool readOnly;
  final void Function()? onTap;
  final String? fieldTitle;
  final bool isRequired;
  final String? exText;
  final Color? fillColor;
  final EdgeInsetsGeometry? padding;
  final FocusNode? focusNode;
  final bool obscureText;
  final bool forProfile;
  final BorderRadius? inputBorderRadius;
  final FloatingLabelBehavior? floatingLabelBehavior;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      textAlignVertical: TextAlignVertical.top,
      controller: controller,
      cursorColor: kColorPrimary,
      style: textStyle ?? AppUIUtils.globalTextStyle,
      // TextStyles.kPrimaryBoldInter(
      // fontSize: TextStyles.k24FontSize, colors: kColorD9D9D9),
      keyboardType: textInputType,
      textCapitalization: TextCapitalization.sentences,
      onChanged: onChanged,
      textInputAction: textInputAction ?? TextInputAction.next,
      maxLength: maxLength,
      initialValue: value,
      textAlign: TextAlign.start,
      expands: expands,
      inputFormatters: inputFormatters,
      maxLines: null,
      // minLines: expands ? null : (minLines ?? 1),
      readOnly: readOnly,
      onTap: onTap,
      focusNode: focusNode,
      obscureText: obscureText,
      obscuringCharacter: '*',
      validator: validator,
      decoration: InputDecoration(
        fillColor: fillColor ?? kColorWhite,
        filled: true,
        isDense: true,
        // alignLabelWithHint: true,
        counterText: !showCounter ? '' : null,
        contentPadding: padding,
        hintMaxLines: null,
        hintText: hintText,
        hintStyle:
            TextStyles.kPrimaryRegular(colors: kColorTextFieldLabel,),
        errorStyle: TextStyles.kPrimaryRegular(
            colors: kColorRedFF0000, fontSize: TextStyles.k10FontSize),
        alignLabelWithHint: true,
        label: Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 0),
            child: AppText(
              text: labelText != null
                  ? ((labelText ?? '') + (isRequired ? ' *' : ''))
                  : '',
              style: TextStyles.kPrimaryRegular(
                fontSize: 14,
                colors: kColorTextGray,
              ),
            ),
          ),
        ),

        // labelText: labelText != null
        //     ? ((labelText ?? '') + (isRequired ? ' *' : ''))
        //     : null,
        // floatingLabelStyle:
        //     AppTextStyles.textFieldLabel(isFloating: true),
        // labelStyle:
        enabledBorder: _enabledBorder(context),
        focusedBorder: _focusedBorder(context),
        floatingLabelBehavior:
            floatingLabelBehavior ?? FloatingLabelBehavior.never,
        errorBorder: _enabledErrorBorder(context),
        focusedErrorBorder: _focusedErrorBorder(context),
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: prefix,
        ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: suffix,
        suffixIconConstraints: const BoxConstraints(),
      ),
    );
  }

  Widget _title(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppTextMedium(
          text: fieldTitle ?? '',
          // style: TextStyles.kPrimaryRegular(),
        ),
        if (isRequired)
          AppText(
            text: ' *',
            style: TextStyles.kPrimaryRegular(),
          ),
      ],
    );
  }

  Widget _ex(BuildContext context) {
    return AppText(
      text: exText ?? '',
      style: TextStyles.kPrimaryRegular(colors: Colors.red),
    );
  }

  InputBorder _enabledBorder(BuildContext context) {
    return OutlineInputBorder(
      gapPadding: 0,
      borderRadius: inputBorderRadius ?? AppUIUtils.primaryBorderRadius,
      borderSide: BorderSide(
        color: error ?? false ? kColorRedFF0000 : kColorBorder,
        width: error ?? false ? 1 : 1,
      ),
    );
  }

  InputBorder _focusedBorder(BuildContext context) {
    return OutlineInputBorder(
      gapPadding: 0,
      borderRadius: inputBorderRadius ?? AppUIUtils.primaryBorderRadius,
      borderSide: BorderSide(
        color: error ?? false ? kColorRedFF0000 : kColorPrimary,
        width: error ?? false ? 1 : 1,
      ),
    );
  }

  InputBorder _enabledErrorBorder(BuildContext context) {
    return OutlineInputBorder(
      gapPadding: 0,
      borderRadius: inputBorderRadius ?? AppUIUtils.primaryBorderRadius,
      borderSide: BorderSide(
        color: kColorRedFF0000,
        width: error ?? false ? 1 : 1,
      ),
    );
  }

  InputBorder _focusedErrorBorder(BuildContext context) {
    return OutlineInputBorder(
      gapPadding: 0,
      borderRadius: inputBorderRadius ?? AppUIUtils.primaryBorderRadius,
      borderSide: BorderSide(
        color: kColorPrimary,
        width: error ?? false ? 1 : 1,
      ),
    );
  }
}
