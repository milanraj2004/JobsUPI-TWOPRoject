import 'dart:io';


import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';

import '../../app/routes/app_pages.dart';
import '../../app_constants/color_constants.dart';
import '../../app_constants/image_constants.dart';
import '../../generated/locales.g.dart';
import '../../widgets/BorderButton.dart';
import '../../widgets/CachedNetworkImage.dart';
import '../../widgets/rounded_button.dart';
import '../app_widgets/AppSvgPicture.dart';
import '../app_widgets/app_spaces.dart';
import '../app_widgets/app_text.dart';
import '../text_styles/text_styles.dart';
import '../ui/app_alert_sheet.dart';
import '../ui/app_confirm_sheet.dart';
import '../ui/app_ui_utils.dart';

class AppDialogs {
  // static void uploadImage({
  //   required BuildContext context,
  //   required void Function({required bool isCamera}) onSelected,
  // }) {
  //   _showBottomSheet(
  //     context: context,
  //     builder: (context) {
  //       return UploadImageSheet(
  //         onSelected: onSelected,
  //       );
  //     },
  //   );
  // }

  static Future<void> selectDate({
    required BuildContext context,
    required void Function(DateTime? date) onSelected,
    required DateTime initialDate,
    required DateTime lastDate,
    required DateTime firstDate,
  }) async {
    // showCupertinoModalPopup<void>(
    //   context: context,
    //   builder: (_) => Container(
    //     height: 220,
    //     decoration: BoxDecoration(color: AppColors.primaryBg),
    //     child: Column(
    //       mainAxisSize: MainAxisSize.min,
    //       children: [
    //         Align(
    //           alignment: Alignment.centerRight,
    //           child: AppTextButton(
    //             text: AppStrings.done,
    //             onPressed: () {
    //               NavHelper.pop(context);
    //             },
    //           ),
    //         ),
    //         SizedBox(
    //           height: 160,
    //           child: CupertinoDatePicker(
    //             backgroundColor: AppColors.primaryBg,
    //             mode: CupertinoDatePickerMode.date,
    //             minimumDate: minDate,
    //             maximumDate: maxDate,
    //             initialDateTime: initialDate,
    //             onDateTimeChanged: onSelected,
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );

    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (BuildContext context, Widget? child) {
        return child!;
      },
    );

    if (date == null) return;

    onSelected(date);
  }

  static Future<void> selectTime({
    required BuildContext context,
    required void Function(TimeOfDay? time) onSelected,
    required TimeOfDay initialTime,
  }) async {
    final time = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (BuildContext context, Widget? child) {
        return child!;
      },
    );

    if (time == null) return;

    onSelected(time);
  }

  static Future<void> alertSheet({
    required BuildContext context,
    required String title,
    required String alertText,
    required String actionButtonText,
    required void Function() positiveClick,
    required void Function() negativeClick,
  }) async {
    await _showBottomSheet(
      context: context,
      builder: (context) {
        return AppAlertDialog(
          title: title,
          alertText: alertText,
          actionButtonText: actionButtonText,
          negativeClick: negativeClick,
          positiveClick: positiveClick,
        );
      },
    );
  }

  static Future<void> confirmSheet({
    required BuildContext context,
    required String title,
    required String confirmText,
    required String actionButtonText,
    required void Function() onConfirm,
  }) async {
    await _showBottomSheet(
      context: context,
      builder: (context) {
        return AppConfirmSheet(
          title: title,
          confirmText: confirmText,
          actionButtonText: actionButtonText,
          onConfirm: onConfirm,
        );
      },
    );
  }

  static Future<void> _showBottomSheet({
    required BuildContext context,
    required Widget Function(BuildContext context) builder,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppUIUtils.primaryRadius),
          topRight: Radius.circular(AppUIUtils.primaryRadius),
        ),
      ),
      builder: builder,
    );
  }

  /*static void showLoadingDialog() {
    Get.dialog(
      barrierDismissible: false,
      transitionCurve: Curves.fastOutSlowIn,
      PopScope(
        canPop: false,
        child: AlertDialog(
          iconPadding: EdgeInsets.zero,
          actionsPadding: EdgeInsets.zero,
          scrollable: true,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          titlePadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          content: Container(
            width: 40,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(
                  color: kColorWhite,
                  strokeWidth: 2,
                ),
                AppSpaces.v10,
                AppText(
                  text: LocaleKeys.loading.tr,
                  style: TextStyles.kPrimarySemiBold(
                    colors: kColorWhite,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }*/

  static void showConfirmDialog({
    required String title,
    required VoidCallback confirmClick,
  }) {
    Get.dialog(
      barrierDismissible: true,
      AlertDialog(
        backgroundColor: kColorWhite,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset("ImageConstants.icConfirm"),
            AppText(
              text: LocaleKeys.areYouSure.tr,
              style: TextStyles.kPrimaryBold(fontSize: TextStyles.k22FontSize),
            ),
            AppSpaces.v6,
            AppText(
              text: title,
              align: TextAlign.center,
              style: TextStyles.kPrimaryRegular(
                fontSize: TextStyles.k16FontSize,
                colors: kColorTextGray,
              ),
            ),
            AppSpaces.v20,
            SizedBox(
              height: 50,
              width: double.maxFinite,
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: BorderButton(LocaleKeys.no.tr, () {
                      Get.back();
                    }, color: kColorPrimary),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: AppButton(LocaleKeys.yes.tr, () {
                      Get.back();
                      confirmClick();
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void showPermissionDialog({
    required String title,
    required VoidCallback confirmClick,
  }) {
    Get.dialog(
      barrierDismissible: true,
      AlertDialog(
        backgroundColor: kColorWhite,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // SvgPicture.asset(ImageConstants.icConfirm),
            AppSpaces.v6,
            AppText(
              text: title,
              align: TextAlign.center,
              style: TextStyles.kPrimaryRegular(
                fontSize: TextStyles.k16FontSize,
                colors: kColorTextGray,
              ),
            ),
            AppSpaces.v20,
            SizedBox(
              height: 50,
              width: double.maxFinite,
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: BorderButton(LocaleKeys.no.tr, () {
                      Get.back();
                    }, color: kColorPrimary),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: AppButton(LocaleKeys.yes.tr, () {
                      Get.back();
                      confirmClick();
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void showSurveyDialog({required VoidCallback confirmClick}) {
    Get.dialog(
      barrierDismissible: true,
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 0,
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // The placeholder for the logo.
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Image.asset(ImageConstants.pulseSurvey, height: 42),
              ),
              // The title text.
              const AppTextBold(
                text: 'We\'d welcome your feedback!',
                fontSize: 18,
              ),
              // The body text.
              AppText(
                text:
                    'Your feedback is important to us — we\'d love to hear your thoughts.',
                maxLines: 4,
              ),
              AppSpaces.v24,
              // The buttons row.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  // Cancel button.
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kColorPrimary,
                        side: const BorderSide(color: kColorPrimary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () {
                        Get.back();
                      },
                      child: AppTextMedium(
                        text: LocaleKeys.cancel.tr,
                        fontSize: 16,
                        color: kColorPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Continue button.
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kColorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () {
                        Get.back();
                        // Navigator.of(context).pop();
                      },
                      child: AppTextMedium(
                        text: LocaleKeys.continueStr.tr,
                        fontSize: 16,
                        color: kColorWhite,
                      ),
                    ),
                  ),
                ],
              ),
              // The powered by text.
              const Padding(
                padding: EdgeInsets.only(top: 20),
                child: Row(
                  children: [
                    AppText(text: 'Powered by ', fontSize: 12),
                    AppTextBold(text: 'Zayed University', fontSize: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void showCourseDialog({
    required List<String> courses, // list from controller
    required RxString selectedCourse, // reactive selected course
    required VoidCallback confirmClick,
  }) {
    Get.dialog(
      barrierDismissible: true,
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextBold(
              text: "Select Courses",
              fontSize: 20,
              color: kDarkGreyZuApp,
            ),
            const SizedBox(height: 6),
            AppText(
              text:
                  "Kindly select the courses you wish, we can proceed with the next steps.",
              fontSize: 14.appText,
              color: kDarkGreyZuApp,
              overflow: TextOverflow.visible,
            ),
            const SizedBox(height: 16),
            AppTextMedium(
              text: "Select",
              fontSize: 14.appText,
              color: kDarkGreyZuApp,
            ),
            const SizedBox(height: 6),
            Obx(
              () => DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  fillColor: kColorWhite,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: kborderColorZuApp, // ✅ normal enabled border
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: kColorPrimary, // ✅ border when focused
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
                hint: AppText(
                  text: "Course",
                  color: kColorTextGray,
                  fontSize: 12.appText,
                ),
                value: selectedCourse.value.isEmpty
                    ? null
                    : selectedCourse.value,
                icon: AppSvgPicture(path: ImageConstants.icDropdown1),
                onChanged: (val) {
                  if (val != null) {
                    selectedCourse.value = val;
                  }
                },
                items: [
                  if (courses.contains("Math"))
                    const DropdownMenuItem(value: "Math", child: Text("Math")),
                  if (courses.contains("Science"))
                    const DropdownMenuItem(
                      value: "Science",
                      child: Text("Science"),
                    ),
                  if (courses.contains("History"))
                    const DropdownMenuItem(
                      value: "History",
                      child: Text("History"),
                    ),
                  if (courses.contains("English"))
                    const DropdownMenuItem(
                      value: "English",
                      child: Text("English"),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kColorPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Get.back();
                  confirmClick();
                },
                child: AppTextBold(
                  text: "Okay",
                  fontSize: 16.appText,
                  color: kColorWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  /*static void showGuestUserDialog() {
    Get.dialog(
      barrierDismissible: true,
      AlertDialog(
        backgroundColor: kColorWhite,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // SvgPicture.asset(ImageConstants.icConfirm),
            AppSpaces.v6,
            AppText(
              text: LocaleKeys.loginToAccess.tr,
              align: TextAlign.center,
              style: TextStyles.kPrimaryRegular(
                  fontSize: TextStyles.k16FontSize, colors: kColorTextGray),
            ),
            AppSpaces.v20,
            SizedBox(
              height: 50,
              width: double.maxFinite,
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: BorderButton(LocaleKeys.cancel.tr, () {
                      Get.back();
                    }, color: kColorPrimary),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: RoundedButton(
                      LocaleKeys.login.tr,
                      () {
                        Get.back();
                        Get.toNamed(Routes.LOGIN);
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }*/

  static void showLogoutDialog(VoidCallback logoutClick) {
    Get.dialog(
      barrierDismissible: true,
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: kColorWhite,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SVG Logout Icon
            SvgPicture.asset(
              ImageConstants.icLogOut, // <-- apna svg path
              width: 71,
              height: 71,
            ),

            const SizedBox(height: 20),

            // Title
            AppTextBold(
              text: "You’ve Logged Out",
              fontSize: 20,
              align: TextAlign.start,
            ),

            // Description
            AppText(
              text:
                  "Logging out will end your session. Proceed only if you’re done.",
              fontSize: 14,
              maxLines: 4,
              align: TextAlign.start,
            ),

            const SizedBox(height: 20),

            // Buttons Row
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kColorPrimary,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12.5,
                      ),
                      side: BorderSide(color: kColorPrimary),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.green),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => Get.back(),
                    child: AppTextMedium(
                      text: "Not Now",
                      fontSize: 16,
                      color: kColorPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12.5,
                      ),
                      foregroundColor: kColorWhite,
                      backgroundColor: kColorPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: logoutClick,
                    child: AppTextMedium(
                      text: "Logout",
                      fontSize: 16,
                      color: kColorWhite,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static void showTripSubmittedDialog(VoidCallback onOkayClick) {
    Get.dialog(
      barrierDismissible: true,
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: kColorWhite,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // SVG Trip Icon
            SvgPicture.asset(
              ImageConstants.icTripSubmitDialog, // <-- apna svg path yaha daalo
              width: 70,
              height: 70,
            ),

            const SizedBox(height: 16),

            // Title
            AppText(
              text: "Trip Submitted Successfully",
              style: TextStyles.kPrimaryBold(fontSize: 18),
              align: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // Description
            AppText(
              text:
                  "Your trip has been submitted successfully!\nWe’ll keep you updated every step of the way.",
              style: TextStyles.kPrimaryRegular(
                fontSize: 14,
                colors: kColorTextGray,
              ),
              align: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // Okay button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kColorPrimary, // fill color
                  foregroundColor: kColorWhite, // text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: onOkayClick,
                child: AppTextMedium(
                  text: "Okay",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void showTripFailedDialog(VoidCallback onTryAgainClick) {
    Get.dialog(
      barrierDismissible: true,
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: kColorWhite,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Error Icon (SVG)
            SvgPicture.asset(
              ImageConstants.icTripFailed, // <-- apna error cross svg path
              width: 68,
              height: 68,
            ),

            const SizedBox(height: 16),

            // Title
            AppTextBold(
              text: "Failed",
              style: TextStyles.kPrimaryBold(fontSize: 18),
              align: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // Description
            AppText(
              text:
                  "Oops! Something went wrong and your trip could not be submitted. Please check your details and try again.",
              style: TextStyles.kPrimaryRegular(
                fontSize: 14,
                colors: kColorTextGray,
              ),
              align: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // Try Again Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kColorPrimary, // button fill
                  foregroundColor: kColorWhite, // text
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: onTryAgainClick,
                child: AppTextMedium(
                  text: "Try Again",
                  fontSize: 16,
                  color: kColorWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void showSuccessDialog(
    String title,
    String subtitle,
    VoidCallback click, {
    String? buttonStr,
    isDismissible = true,
  }) {
    Get.dialog(
      barrierDismissible: isDismissible,
      AlertDialog(
        backgroundColor: kColorWhite,
        contentPadding: EdgeInsets.zero,
        content: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset("ImageConstants.icChecked"),
                  AppSpaces.v10,
                  FittedBox(
                    child: AppText(
                      text: title,
                      style: TextStyles.kPrimaryBold(
                        fontSize: TextStyles.k22FontSize,
                      ),
                    ),
                  ),
                  AppSpaces.v6,
                  AppText(
                    text: subtitle,
                    fontSize: 16,
                    align: TextAlign.center,
                    color: kColorTextGray,
                  ),
                  AppSpaces.v20,
                  SizedBox(
                    height: 50,
                    width: double.maxFinite,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: AppButton(
                            backgroundColor: kColorPrimary,
                            textColor: kColorWhite,
                            buttonStr ?? LocaleKeys.continueStr.tr,
                            click,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (isDismissible)
              Positioned(
                right: 10,
                top: 10,
                child: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(Icons.close, color: kColorHintTextGray),
                ),
              ),
          ],
        ),
      ),
    );
  }

  static imagePreviewDialog(File? item, {String url = ""}) {
    Get.dialog(
      Dialog(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: Get.height * 0.6),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                item != null
                    ? Image.file(item)
                    : AppCachedNetworkImage(imageUrl: url),
                Positioned(
                  right: 10,
                  top: 10,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(Icons.close),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static void hideLoadingDialog() {
    Get.back();
  }

  // static void showLocationPermissionDenyDialog(VoidCallback click) {
  //   Get.dialog(
  //     barrierDismissible: true,
  //     AlertDialog(
  //       backgroundColor: kColorWhite,
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         crossAxisAlignment: CrossAxisAlignment.center,
  //         children: [
  //           SvgPicture.asset(ImageConstants.icEnableLocation),
  //           AppSpaces.v10,
  //           AppText(
  //             text: LocaleKeys.locationDisabled.tr,
  //             align: TextAlign.center,
  //             style: TextStyles.kPrimaryBoldPoppins(
  //               fontSize: TextStyles.k22FontSize,
  //             ),
  //           ),
  //           AppSpaces.v6,
  //           AppText(
  //             text: LocaleKeys.enableLocationSettings.tr,
  //             style: TextStyles.kPrimaryRegular(fontSize: TextStyles.k16FontSize, colors: kColorTextGray),
  //           ),
  //           AppSpaces.v20,
  //           SizedBox(
  //             height: 50,
  //             width: double.maxFinite,
  //             child: Row(
  //               mainAxisSize: MainAxisSize.max,
  //               children: [
  //                 Expanded(
  //                   child: BorderButton(LocaleKeys.cancel.tr, () {
  //                     Get.back();
  //                   }, color: kColorPrimary),
  //                 ),
  //                 const SizedBox(
  //                   width: 20,
  //                 ),
  //                 Expanded(
  //                   child: RoundedButton(
  //                     LocaleKeys.settings.tr,
  //                     click,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }
  //
  // static void showGPSLocationOffDialog(VoidCallback click) {
  //   Get.dialog(
  //     barrierDismissible: true,
  //     AlertDialog(
  //       backgroundColor: kColorWhite,
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         crossAxisAlignment: CrossAxisAlignment.center,
  //         children: [
  //           SvgPicture.asset(ImageConstants.icEnableLocation),
  //           AppSpaces.v10,
  //           AppText(
  //             text: LocaleKeys.gpsDisabled.tr,
  //             align: TextAlign.center,
  //             style: TextStyles.kPrimaryBoldPoppins(
  //               fontSize: TextStyles.k22FontSize,
  //             ),
  //           ),
  //           AppSpaces.v6,
  //           AppText(
  //             text: LocaleKeys.enableGpsSettings.tr,
  //             style: TextStyles.kPrimaryRegular(fontSize: TextStyles.k16FontSize, colors: kColorTextGray),
  //           ),
  //           AppSpaces.v20,
  //           SizedBox(
  //             height: 50,
  //             width: double.maxFinite,
  //             child: Row(
  //               mainAxisSize: MainAxisSize.max,
  //               children: [
  //                 Expanded(
  //                   child: BorderButton(LocaleKeys.cancel.tr, () {
  //                     Get.back();
  //                   }, color: kColorPrimary),
  //                 ),
  //                 const SizedBox(
  //                   width: 20,
  //                 ),
  //                 Expanded(
  //                   child: RoundedButton(
  //                     LocaleKeys.settings.tr,
  //                     click,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }
}
