import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../app_constants/color_constants.dart';
import '../app_constants/image_constants.dart';

Widget getPhoneTextField(
  bool isPhoneSelected,
  TextEditingController controller,
  void Function(String countryCode) onChange, {
  String initialSelection = "SA",
  Function(String value)? onTextChange,
  Widget? suffix,
}) {
  return TextField(
    textAlign: TextAlign.start,
    keyboardType: isPhoneSelected ? TextInputType.phone : TextInputType.emailAddress,
    controller: controller,
    onChanged: onTextChange,
    decoration: InputDecoration(
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.px),
        borderSide: const BorderSide(color: kColorBorderGray),
      ),
      filled: true,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelText: isPhoneSelected ? "LocaleKeys.yourMobileNumber.tr" : "LocaleKeys.yourEmailAddress.tr",
      labelStyle: TextStyle(fontSize: 14.px, color: kColorTextGray, fontFamily: "Poppins", fontWeight: FontWeight.w500),
      fillColor: Colors.white,
      prefixIcon: isPhoneSelected
          ? InkWell(
              onTap: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // CountryCodePicker(
                  //   onChanged: onChange,
                  //   // Initial selection and favorite can be one of code ('IT') OR dial_code('+39')
                  //   initialSelection: initialSelection,
                  //   favorite: const ['+971', 'AE'],
                  //   // optional. Shows only country name and flag
                  //   showCountryOnly: false,
                  //   hideMainText: true,
                  //   showFlagMain: true,
                  //   padding: const EdgeInsets.all(0),
                  //   showDropDownButton: false,
                  //   // optional. Shows only country name and flag when popup is closed.
                  //   showOnlyCountryWhenClosed: true,
                  //   // optional. aligns the flag and the Text left
                  //   alignLeft: false,
                  // ),
                  SvgPicture.asset("ImageConstants.icDropDown"),
                  const SizedBox(
                    width: 10,
                  ),
                  Container(
                    height: 55,
                    color: Colors.grey,
                    width: 1,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  // VerticalDivider(thickness: 10,width: 10,color: Colors.blueAccent,)
                ],
              ),
            )
          : Container(
              padding: const EdgeInsets.all(14),
              child: SvgPicture.asset("ImageConstants.icEmail",
                  colorFilter: ColorFilter.mode(WidgetStateColor.resolveWith((states) {
                    return Colors.black;
                  }), BlendMode.srcIn))),
      // suffix: SizedBox(width: 40, height: 50, child: suffix),
      suffixIcon: suffix,
      suffixIconConstraints: const BoxConstraints(maxHeight: 30, maxWidth: 70, minWidth: 50),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.px),
        borderSide: const BorderSide(color: kColorBorderGray),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.px),
        borderSide: const BorderSide(color: kColorBorderGray),
      ),
    ),
  );
}
