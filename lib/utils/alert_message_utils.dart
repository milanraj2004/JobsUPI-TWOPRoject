import 'dart:io';

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../app_constants/color_constants.dart';
import '../generated/locales.g.dart';
import 'app_widgets/app_text.dart';
import 'logger_utils.dart';
import 'text_styles/text_styles.dart';

class AlertMessageUtils {
  /// show success popup snackBar message
  ///

  /*void showFileDownloadSnackBar(File file) {
    Get.snackbar(
      LocaleKeys.downloadComplete.tr,
      LocaleKeys.fileDownloadedSuccessfully.tr,
      backgroundColor: kColorGreen,
      colorText: kColorWhite,
      mainButton: TextButton(
        onPressed: () {
          OpenFile.open(file!.path);
        },
        child: AppText(text: LocaleKeys.open.tr),
      ),
    );
  }

  void showFileDownloadFailedSnackBar() {
    Get.snackbar(
      LocaleKeys.downloadFailed.tr,
      LocaleKeys.unableDownloadFile.tr,
      backgroundColor: kColorRed,
      colorText: kColorWhite,
    );
  }
*/
  void showSuccessSnackBar(String message) {
    Get.snackbar(
      'Success',
      message,
      titleText: AppText(
          text: 'Success',
          style: TextStyles.kPrimaryRegular(colors: kColorWhite)),
      messageText: AppText(
        text: message,
        style: TextStyles.kPrimaryRegular(colors: kColorWhite),
      ),
      snackPosition: SnackPosition.BOTTOM,
      colorText: kColorBlack,
      backgroundColor: kColorPrimary,
      margin: const EdgeInsets.all(12),
    );
  }

  /// show error popup snackBar message
  void showErrorSnackBar(String message) {
    Get.snackbar(
      'Error',
      message,
      titleText: AppText(
        text: 'Error',
        style: TextStyles.kPrimaryRegular(colors: kColorRedFF0000),
      ),
      messageText: AppText(
        text: message,
        style: TextStyles.kPrimaryRegular(colors: kColorWhite),
      ),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: kColorWhite,
      margin: const EdgeInsets.only(bottom: 10, left: 8, right: 8),
    );
  }

  void showErrorSnackBar1(String text) {
    Flushbar<void>(
      message: text,
      messageText: AppText(
        text: text,
        style: TextStyles.kPrimaryRegular(colors: kColorWhite),
      ),
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(8),
      // leftBarIndicatorColor: Colors.white,
      duration: const Duration(seconds: 3),
      backgroundColor: kColorBlack,
    ).show(Get.context!);
  }

  void showSuccessSnackBar1(BuildContext context, String text) {
    Flushbar<void>(
      message: text,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(8),
      leftBarIndicatorColor: kColorWhite,
      duration: const Duration(seconds: 3),
      backgroundColor: kColorWhite,
      messageText: AppText(
        text: text,
        style: TextStyles.kPrimaryRegular(colors: kColorGreen48A300),
      ),
    ).show(context);
  }

  /// show circular progress bar
  void showProgressDialog() {
    try {
      showDialog(
        context: Get.overlayContext!,
        builder: (_) => WillPopScope(
          child: Container(
            decoration: BoxDecoration(color: kColorWhite.withOpacity(.5)),
            child: SizedBox(
              width: 60,
              height: 60,
              child: SpinKitFadingCircle(
                color: kColorBlack,
                size: 50.0,
              ),
            ),
          ),
          onWillPop: () async => false,
        ),
      );
    } catch (e) {
      LoggerUtils.logException('showProgressDialog', e);
    }
  }

  /// hider circular progress bar
  void hideProgressDialog() {
    try {
      // if (Navigator.of(Get.overlayContext!).canPop()) {
      //   Navigator.of(Get.overlayContext!).pop();
      // }
      Navigator.of(Get.overlayContext!).pop();
    } catch (ex) {
      LoggerUtils.logException('hideProgressDialog', ex);
    }
  }
}
