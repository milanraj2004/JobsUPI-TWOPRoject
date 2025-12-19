//
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
//
// class RoundedRadioButton extends GetView<LanguageScreenController> {
//   var isSelected = false;
//   var text = "";
//   double? fontSize;
//   bool? forDocument;
//   VoidCallback click;
//
//   RoundedRadioButton(this.isSelected, this.text, this.click,
//       {super.key, this.fontSize, this.forDocument = false});
//
//   // LanguageController get controller => Get.find();
//
//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: isSelected
//           ? forDocument == true
//               ? Colors.transparent
//               : kColorWhite
//           : Colors.transparent,
//       clipBehavior: Clip.hardEdge,
//       borderRadius: const BorderRadius.all(Radius.circular(20)),
//       child: InkWell(
//         splashColor: Colors.transparent,
//         onTap: () {
//           click();
//         },
//         child: Container(
//           padding: EdgeInsets.all(1.7.h),
//           decoration: BoxDecoration(
//               border: Border.all(
//                 color: isSelected
//                     ? forDocument == true
//                         ? kColorPrimary
//                         : Colors.transparent
//                     : Color.fromRGBO(218, 218, 218, 1),
//               ),
//               borderRadius: BorderRadius.circular(20)),
//           child: Row(
//             children: [
//               AppTextMedium(
//                 text: text,
//                 fontSize: fontSize,
//                 color: isSelected
//                     ? kColorPrimary
//                     : forDocument == true
//                         ? kColorTextGrayVariant
//                         : kColorWhiteShade,
//               ),
//               const Spacer(),
//               isSelected
//                   ? SvgPicture.asset("ImageConstants.radioChecked")
//                   : SvgPicture.asset(
//                       "ImageConstants.radioUnchecked",
//                       colorFilter:
//                           ColorFilter.mode(kColorBorderGray, BlendMode.srcIn),
//                     ),
//               // if (isSelected) SvgPicture.asset(ImageConstants.radioChecked) else SvgPicture.asset(ImageConstants.radioUnchecked),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
