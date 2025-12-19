// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:the_gala/app_constants/color_constants.dart';
// import 'package:the_gala/helpers/localization/localization.dart';
// import 'package:the_gala/utils/app_widgets/app_size_extension.dart';
// import 'package:the_gala/utils/app_widgets/app_spaces.dart';
// import 'package:the_gala/utils/app_widgets/app_text.dart';
// import 'package:the_gala/utils/text_styles/text_styles.dart';
// import 'package:the_gala/utils/ui/app_ui_utils.dart';
//
// class DrawerWidget extends StatelessWidget {
//   const DrawerWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       width: 0.75.screenWidth,
//       backgroundColor: kColorWhite,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(0),
//       ),
//       child: SafeArea(
//         child: Column(
//           // Important: Remove any padding from the ListView.
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   SizedBox(
//                     width: 0.6.screenWidth,
//                     child: AppText(
//                       text: AppStrings.appName,
//                       style: TextStyles.kPrimaryBoldPoppins(
//                         fontSize: TextStyles.k24FontSize,
//                         // colors: kColorBackground,
//                       ),
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       Get.back();
//                     },
//                     child: SvgPicture.asset('kIconDrawerClose'),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: ListView.separated(
//                 itemCount: DrawerData.drawerDataList.length,
//                 shrinkWrap: true,
//                 padding: EdgeInsets.zero,
//                 itemBuilder: (context, index) {
//                   var data = DrawerData.drawerDataList[index];
//                   return GestureDetector(
//                     onTap: () {
//                       if ((data.routeTo ?? '').isNotEmpty) {
//                         Get.back();
//                         Get.toNamed(data.routeTo ?? '');
//                       }
//                     },
//                     child: Container(
//                       margin: EdgeInsets.only(top: 8, bottom: 8),
//                       padding:
//                           EdgeInsets.symmetric(vertical: 10, horizontal: 18),
//                       decoration: BoxDecoration(
//                         color: kColorBackground,
//                       ),
//                       child: Row(
//                         children: [
//                           SizedBox(
//                             width: 0.06.screenWidth,
//                             child: SvgPicture.asset(
//                               data.iconName ?? '',
//                               height: AppUIUtils.iconHeight,
//                               width: AppUIUtils.iconWidth,
//                             ),
//                           ),
//                           AppSpaces.h12,
//                           AppText(
//                             text: data.name ?? '',
//                             style: TextStyles.kPrimaryMedium(
//                               fontSize: TextStyles.k16FontSize,
//                               colors: kColorSecondPrimary,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//                 separatorBuilder: (context, index) {
//                   return Divider(
//                     height: 0,
//                     color: kColorBorderColor,
//                     thickness: 0.6,
//                   );
//                 },
//               ),
//             ),
//             // Column(
//             //   children: [
//             //     AppText(
//             //       text:
//             //           'v${AppConst.packageInfo?.version ?? ''} | kMadeInIndia',
//             //       style: TextStyles.kPrimaryRegular(
//             //           colors: kColorWhite, fontSize: TextStyles.k12FontSize),
//             //     ),
//             //     SizedBox(
//             //       width: 0.5.screenWidth,
//             //       child: AppText(
//             //         text: 'kCopyRightText',
//             //         align: TextAlign.center,
//             //         style: TextStyles.kPrimaryRegular(
//             //             colors: kColorWhite, fontSize: TextStyles.k12FontSize),
//             //       ),
//             //     ),
//             //     AppSpaces.v12,
//             //   ],
//             // ),
//           ],
//         ),
//       ),
//     );
//   }
// }
