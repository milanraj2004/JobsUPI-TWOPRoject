import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../app_constants/color_constants.dart';
import 'app_widgets/app_text.dart';
import 'text_styles/text_styles.dart';

class Toast {
  static void showToast(String? message) {
    toastification.dismissAll(delayForAnimation: false);
    toastification.show(
        title: AppText(
          text: message ?? "",
          maxLines: 3,
          style: TextStyles.kPrimaryRegular(
            colors: Colors.white,
          ),
        ),
        autoCloseDuration: const Duration(seconds: 3),
        style: ToastificationStyle.fillColored,
        type: ToastificationType.info,
        margin: const EdgeInsets.only(right: 40),
        primaryColor: kColorPrimary);
  }

  static void showSuccessToast(String? message,
      {Duration autoCloseDuration = const Duration(seconds: 3)}) {
    toastification.dismissAll(delayForAnimation: false);
    toastification.show(
        title: AppText(
          text: message ?? "",
          maxLines: 3,
          style: TextStyles.kPrimaryRegular(
            colors: Colors.white,
          ),
        ),
        autoCloseDuration: autoCloseDuration,
        style: ToastificationStyle.fillColored,
        type: ToastificationType.success,
        margin: const EdgeInsets.only(right: 40),
        primaryColor: Colors.green);
  }

  static void showErrorToast(String? message) {
    if (message?.isEmpty == true || message == null) {
      return;
    }
    toastification.dismissAll(delayForAnimation: false);
    toastification.show(
        title: AppText(
          text: message,
          maxLines: 3,
          style: TextStyles.kPrimaryRegular(
            colors: Colors.white,
          ),
        ),
        autoCloseDuration: const Duration(seconds: 3),
        style: ToastificationStyle.fillColored,
        type: ToastificationType.error,
        margin: const EdgeInsets.only(right: 40),
        primaryColor: Colors.red);
  }
}
