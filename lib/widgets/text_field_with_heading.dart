import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intransit/widgets/text_utils.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


import '../app_constants/color_constants.dart';

Widget getInputField(
  String headingText,
  String labelText,
  String icon, {
  TextEditingController? textController,
  VoidCallback? click,
  bool readOnly = false,
  bool isPassword = false,
  bool isPasswordVisible = false,
  TextInputType keyboardType = TextInputType.text,
}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 16),
      NormalText(
        text: headingText.tr,
        textAlign: TextAlign.start,
        fontWeight: FontWeight.w600,
        size: 14,
        color: kColorTextColor,
      ),
      const SizedBox(
        height: 10,
      ),
      TextField(
        textAlign: TextAlign.start,
        readOnly: readOnly,
        keyboardType: keyboardType,
        controller: textController,
        obscureText: (isPassword && !isPasswordVisible),
        enableSuggestions: !isPassword,
        autocorrect: !isPassword,
        onTapOutside: (event){
          FocusManager.instance.primaryFocus?.unfocus();
        },
        onTap: isPassword ? null : click,
        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.px),
            borderSide: BorderSide(width: 1, color: kColorPrimary),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          labelText: labelText.tr,
          hintText: labelText.tr,
          labelStyle: TextStyle(
            fontSize: 14.px,
            color: kColorHintTextGray,
            fontFamily: "Poppins",
            fontWeight: FontWeight.w500,
          ),
          fillColor: Colors.transparent,
          filled: true,
          focusColor: kColorPrimary,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.px),
            gapPadding: 0,
            borderSide: BorderSide(width: 1, color: kColorBorder),
          ),
          prefixIcon: Container(
            padding: const EdgeInsets.all(14),
            child: SvgPicture.asset(icon),
          ),
          suffixIcon: isPassword
              ? IconButton(
                  padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                  icon: isPasswordVisible
                      ? const Icon(
                          Icons.visibility_outlined,
                          color: kColorHintTextGray,
                        )
                      : const Icon(
                          Icons.visibility_off_outlined,
                          color: kColorHintTextGray,
                        ),
                  iconSize: 24,
                  onPressed: click,
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.px), borderSide: BorderSide(width: 1, color: kColorPrimary)),
        ),
      ),
    ],
  );
}

/*
Widget getInputField(String headingText, String labelText, String icon, {TextEditingController? textController, VoidCallback? click, bool readOnly = false}) {
  Color iconColor = kColorTextGray;
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 16),
      NormalText(
        text: headingText.tr,
        textAlign: TextAlign.start,
        fontWeight: FontWeight.w600,
        size: 14,
        color: kColorTextColor,
      ),
      const SizedBox(
        height: 10,
      ),
      Focus(
        onFocusChange: (hasFocus) {
          print("object $hasFocus");
          if (hasFocus) {
            iconColor = kColorPrimary;
          } else {
            iconColor = kColorTextGray;
          }
        },
        child: TextField(
          textAlign: TextAlign.start,
          readOnly: readOnly,
          onTap: click,
          controller: textController,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.px),
              borderSide: const BorderSide(color: kColorBorderGray),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.px),
              borderSide: const BorderSide(color: kColorBorderGray),
            ),
            floatingLabelBehavior: FloatingLabelBehavior.never,
            labelText: labelText.tr,
            labelStyle: TextStyle(fontSize: 14.px, color: kColorTextGray, fontFamily: "Poppins", fontWeight: FontWeight.w500),
            fillColor: Colors.white,
            filled: true,
            focusColor: kColorPrimary,
            prefixIcon: Container(padding: const EdgeInsets.all(14), child: SvgPicture.asset(icon, colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn))),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.px),
              borderSide: BorderSide(color: kColorBorderGray),
            ),
          ),
        ),
      ),
    ],
  );
}
*/
