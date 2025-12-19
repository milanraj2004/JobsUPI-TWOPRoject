import 'package:flutter/material.dart';

import 'app_text.dart';

Widget appRadioButton({
  required String title,
  required int value,
  required int groupValue,
  required Function(int? value) onChanged,
}) {
  return RadioListTile(
    contentPadding: EdgeInsets.zero,
    value: value,
    groupValue: groupValue,
    onChanged: onChanged,
    title:  AppTextMedium(text:title),
  );
}
