// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
//
// import '../../app_constants/color_constants.dart';
// import 'app_text.dart';
// import 'back_button_with_text.dart';

/*
AppBar appBarWidget({
  required BuildContext context,
  required String titleText,
  required VoidCallback onTap,
  Widget? actions,
  Color? shadowColor,
  double? elevation,
  bool isShowBackButton = true,
  bool automaticallyImplyLeading = false,
  bool isShowActions = true,
}) {
  return AppBar(
    systemOverlayStyle: SystemUiOverlayStyle(
      // Status bar color
      statusBarColor: kColorBlueShade1,
    ),
    automaticallyImplyLeading: automaticallyImplyLeading,
    surfaceTintColor: kColorBlueShade1,
    backgroundColor: kColorBlueShade1,
    shadowColor: shadowColor ?? kColorBlack,
    elevation: elevation ?? 0,
    centerTitle: false,
    leadingWidth: automaticallyImplyLeading ? 20 : 0,
    scrolledUnderElevation: 0,
    actions: isShowActions == true
        ? [
            actions ??
                GestureDetector(
                  onTap: () {
                    Get.toNamed(
                      kRouteSettingsView,
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: SvgPicture.asset(kIconUserProfile),
                  ),
                ),
          ]
        : [],
    title: backButtonWithText(
      context,
      text: titleText,
      onTap: onTap,
      isShowBackButton: isShowBackButton,
    ),
  );
}

customAppBar(BuildContext context, controller,
    {String title = AppStrings.appName}) {
  return AppBar(
    automaticallyImplyLeading: true,
    surfaceTintColor: kColorBackground,
    backgroundColor: kColorBackground,
    shadowColor: kColorBlack,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    leadingWidth: 50,
    titleSpacing: 20,
    actions: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 18),
        child: Row(
          children: [
            GestureDetector(
              // onTap: () => Get.toNamed(
              //   kRouteSettingsView,
              // ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Icon(
                  Icons.notifications_outlined,
                  size: 26,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => Get.toNamed(
                kRouteSettingsView,
              ),
              child: SvgPicture.asset(kIconUserProfile),
            ),
          ],
        ),
      )
    ],
    title: AppText(
      text: title,
      style: TextStyles.kPrimaryMedium(
        fontSize: TextStyles.k24FontSize,
        colors: kColorPrimary,
      ),
    ),
  );
}
*/
