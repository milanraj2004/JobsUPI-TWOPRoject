import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';
import '../../app_constants/color_constants.dart';
import '../utils/text_styles/text_styles.dart';

class AppTextFieldJobsUPI extends StatelessWidget {
  final String? label;
  final String? hint;
  final bool isRequired;
  final String? errorText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final Widget? suffixIcon;
  final int? maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final VoidCallback? onTap;
  final Function(String)? onSubmit;
  final Color? hintColor;
  final TextStyle? style;
  final TextCapitalization? textCapitalization;
  final InputDecoration? decoration;

  /// NOT MANDATORY

  final AutovalidateMode autovalidateMode;

  const AppTextFieldJobsUPI({
    super.key,
    this.label,
    this.hint,
    this.isRequired = false,
    this.errorText,
    this.controller,
    this.validator,
    this.inputFormatters,
    this.readOnly = false,
    this.suffixIcon,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.onChanged,
    this.onTap,
    this.hintColor,
    this.style,
    this.textCapitalization,
    this.decoration, // 👈 added
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    /// If user passed autovalidateMode → use that
    /// Else → disabled
    final autoMode = autovalidateMode ?? AutovalidateMode.disabled;

    final defaultDecoration = InputDecoration(
      labelText: label,
      labelStyle: TextStyles.kPrimaryRegular(
        colors: Colors.white,
        fontSize: 16.appText,
      ),
      hintText: hint ?? "This field is mandatory",
      hintStyle: TextStyle(color: hintColor ?? kColorTextGray, fontSize: 13),
      errorText: errorText,
      counterText: "",
      floatingLabelBehavior: FloatingLabelBehavior.always,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: maxLines == 1 ? 14 : 18,
      ),
      suffixIcon: suffixIcon != null
          ? Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: suffixIcon,
      )
          : null,
      suffixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.white54),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.white),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
    );

    return TextFormField(
      autovalidateMode: autoMode,
      textCapitalization: textCapitalization ?? TextCapitalization.sentences,
      controller: controller,
      inputFormatters: inputFormatters,
      readOnly: readOnly,
      showCursor: !readOnly,
      onChanged: onChanged,
      onTap: onTap,
      onFieldSubmitted: onSubmit,
      validator: (val) {
        if (validator != null) return validator!(val);

        if (isRequired && (val == null || val.trim().isEmpty)) {
          return "This field is mandatory";
        }
        return null;
      },
      maxLength: maxLength,
      style:
      style ??
          TextStyles.kPrimaryRegular(
            colors: Colors.white,
            fontSize: 16.appText,
            fontFamily: "League Spartan",
          ),
      keyboardType: keyboardType ?? TextInputType.text,
      maxLines: maxLines,
      decoration: decoration ?? defaultDecoration,
    );
  }
}
