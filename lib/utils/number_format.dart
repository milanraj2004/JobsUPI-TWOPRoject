import 'package:get/get.dart';
import 'package:intl/intl.dart';

String formatNumber(num amount) {
  try {
    return NumberFormat.compactCurrency(
      decimalDigits: 0,
      symbol: '', // if you want to add currency symbol then pass that in this else leave it empty.
    ).format(amount);
  } catch (e) {
    e.printError();
    return "";
  }
}
