import 'package:flutter/material.dart';
import 'package:intransit/widgets/text_utils.dart';


import '../app_constants/color_constants.dart';

Widget buildTabButton(String text, bool isPhoneSelected, VoidCallback click) {
  return Expanded(
    child: GestureDetector(
      onTap: click,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isPhoneSelected ? kColorPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.center,
        child: NormalText(
          text: text,
          color: isPhoneSelected ? Colors.white : kColorTextColor,
          size: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
