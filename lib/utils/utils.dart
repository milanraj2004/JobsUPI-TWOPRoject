import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../db/prefs.dart';
import 'dialogs/app_dialogs.dart';

const kDummyImage = "https://placehold.co/600x400.png";

String getPriceBeforeDiscount(int? price, int? discount) {
  try {
    if (price != null && discount != null) {
      return formatNumber((price + (price * discount)) / 100);
    } else {
      return "";
    }
  } catch (e) {
    e.printError();
    return "";
  }
}

String getLocaleString({String? bn = "", String? ar = "", String? en = ""}) {
  if (Prefs.isArabic && ar?.isNotEmpty == true) {
    return ar ?? "";
  } else {
    return en ?? "";
  }
}

String formatNumber(num price) {
  try {
    NumberFormat numberFormat = NumberFormat.decimalPattern('hi');
    return numberFormat.format(price);
  } on Exception catch (e) {
    e.printError();
    return price.toStringAsFixed(0);
  }
}

void doPrint(data) {
  if (kDebugMode) {
    print(data);
  }
}

void handleGuestCheckTap(Function() tap) {
  if (Prefs.isLogin == false) {
    // AppDialogs.showGuestUserDialog();
  } else {
    tap();
  }
}
