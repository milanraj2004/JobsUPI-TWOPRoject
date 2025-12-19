import 'package:flutter/services.dart';

class EnglishArabicNumberFormatter extends TextInputFormatter {
  final RegExp _regExp = RegExp(r'[a-zA-Z\u0600-\u06FF0-9 ]');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    String filtered = newValue.text
        .split('')
        .where((char) => _regExp.hasMatch(char))
        .join();

    return newValue.copyWith(
      text: filtered,
      selection: TextSelection.collapsed(offset: filtered.length),
    );
  }
}
