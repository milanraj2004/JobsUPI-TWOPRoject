// import 'package:flutter/material.dart';
// import 'package:the_gala/app_constants/color_constants.dart';
// import 'package:the_gala/utils/app_widgets/app_spaces.dart';
// import 'package:the_gala/utils/app_widgets/app_text.dart';
// import 'package:the_gala/utils/text_styles/text_styles.dart';
// import 'package:the_gala/utils/ui/app_ui_utils.dart';
//
// class AppDropDown<T> extends StatelessWidget {
//   const AppDropDown({
//     required this.items,
//     required this.string,
//     required this.onChanged,
//     super.key,
//     this.selectedItem,
//     this.prefix,
//     this.labelText,
//     this.labelStyle,
//     this.floatingLabelStyle,
//     this.hintText,
//     this.error = false,
//     this.fieldTitle,
//     this.isRequired = false,
//     this.padding = const EdgeInsets.symmetric(
//       horizontal: 16,
//       vertical: 8,
//     ),
//     this.validator,
//     this.showSearchBox = true,
//   });
//
//   final List<T> items;
//   final T? selectedItem;
//   final String Function(T item) string;
//   final void Function(T? value)? onChanged;
//   final Widget? prefix;
//   final String? labelText;
//   final TextStyle? labelStyle;
//   final TextStyle? floatingLabelStyle;
//   final String? hintText;
//   final bool error;
//   final String? fieldTitle;
//   final bool isRequired;
//   final EdgeInsetsGeometry padding;
//   final String? Function(T? value)? validator;
//   final bool? showSearchBox;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (fieldTitle != null) ...[
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               AppText(
//                 text: fieldTitle!,
//                 style: TextStyles.kPrimaryBoldPoppins(),
//               ),
//               if (isRequired)
//                 AppText(
//                   text: ' *',
//                   style: TextStyles.kPrimaryBoldPoppins(),
//                 ),
//             ],
//           ),
//           AppSpaces.v8,
//         ],
//         DropdownSearch<T>(
//           enabled: onChanged != null,
//           onChanged: onChanged,
//           selectedItem: selectedItem,
//           items: items,
//           itemAsString: string,
//           popupProps: PopupProps.menu(
//             fit: FlexFit.loose,
//             showSearchBox: showSearchBox ?? true,
//             searchDelay: Duration.zero,
//             itemBuilder: (context, item, isSelected) {
//               final isSelected = selectedItem == item;
//               print('isSelected ------ $isSelected');
//               print('selectedItem ------ ${selectedItem}');
//               return Container(
//                 color: kColorBackground,
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 8,
//                   horizontal: 16,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     AppText(
//                       text: string(item),
//                       style: TextStyles.kPrimaryMedium(
//                         fontSize: AppUIUtils.dropdownFontSize,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     // Divider(color: kColorSecondPrimary, height: 1),
//                   ],
//                 ),
//               );
//             },
//             searchFieldProps: TextFieldProps(
//               style: TextStyles.kPrimaryBoldPoppins(
//                 fontSize: TextStyles.k20FontSize,
//                 colors: kColorSecondPrimary,
//               ),
//               decoration: InputDecoration(
//                 hintText: 'Search',
//                 constraints: BoxConstraints(minHeight: 40, maxHeight: 42),
//                 hintStyle: TextStyles.kPrimaryBoldPoppins(
//                   fontSize: TextStyles.k18FontSize,
//                   colors: kColorSecondPrimary,
//                 ),
//                 alignLabelWithHint: true,
//                 contentPadding: const EdgeInsets.only(left: 18),
//                 fillColor: kColorBackground,
//                 filled: true,
//                 border: _enabledBorder,
//                 enabledBorder: _enabledBorder,
//                 focusedBorder: _focusedBorder,
//               ),
//             ),
//           ),
//           clearButtonProps: const ClearButtonProps(
//             icon: Icon(
//               Icons.clear,
//               size: 16,
//             ),
//             isVisible: false,
//             constraints: BoxConstraints(),
//             padding: EdgeInsets.zero,
//             iconSize: 16,
//             alignment: Alignment.centerRight,
//           ),
//
//           /// dropdown icon
//           // dropdownButtonProps: DropdownButtonProps(
//           //   // iconSize: 16,
//           //   iconSize: 24,
//           //   padding: EdgeInsets.zero,
//           //   // visualDensity: VisualDensity(horizontal: -4),
//           //   icon: SvgPicture.asset(kIconDropDown),
//           //   color: kColorWhite,
//           //   disabledColor: kColorWhite,
//           // ),
//           validator: validator,
//           dropdownDecoratorProps: DropDownDecoratorProps(
//             baseStyle: AppUIUtils.globalTextStyle,
//     baseStyle: TextStyles.kPrimaryBoldInter(
//               fontSize: TextStyles.k18FontSize,
//               // colors: kColorPrimary,
//               colors: kColorBackground,
//             ),
//
//             dropdownSearchDecoration: InputDecoration(
//               fillColor: kColorBackground,
//               filled: true,
//               isDense: true,
//               contentPadding: padding,
//               hintText: hintText,
//               hintStyle:
//                   TextStyles.kPrimaryMedium(colors: kColorTextFieldLabel),
//               labelText: labelText,
//               // floatingLabelStyle:
//               //     AppTextStyles.textFieldLabel(isFloating: true),
//               labelStyle: TextStyles.kPrimaryMedium(),
//               enabledBorder: _enabledBorder,
//               focusedBorder: _focusedBorder,
//               errorBorder: _enabledErrorBorder,
//               focusedErrorBorder: _focusedErrorBorder,
//               prefixIcon: prefix,
//               prefixIconConstraints: const BoxConstraints(),
//               disabledBorder: _enabledBorder,
//               // constraints: BoxConstraints(
//               //   maxHeight: 30,
//               //   minHeight: 30,
//               //   maxWidth: 0.50.screenWidth,
//               //   minWidth: 0.50.screenWidth,
//               // ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   InputBorder get _enabledBorder {
//     return OutlineInputBorder(
//       borderRadius: AppUIUtils.primaryBorderRadius,
//       borderSide: BorderSide(
//         color: error ? Colors.red : kColorBorderColor,
//         width: error ? 0.7 : AppUIUtils.borderWidth,
//       ),
//     );
//   }
//
//   InputBorder get _focusedBorder {
//     return OutlineInputBorder(
//       borderRadius: AppUIUtils.primaryBorderRadius,
//       borderSide: BorderSide(
//         color: error ? Colors.red : kColorBorderColor,
//         width: error ? 0.7 : AppUIUtils.borderWidth,
//       ),
//     );
//   }
//
//   InputBorder get _enabledErrorBorder {
//     return OutlineInputBorder(
//       borderRadius: AppUIUtils.primaryBorderRadius,
//       borderSide: BorderSide(
//         color: kColorRed,
//         width: error ? 0.7 : AppUIUtils.borderWidth,
//       ),
//     );
//   }
//
//   InputBorder get _focusedErrorBorder {
//     return OutlineInputBorder(
//       borderRadius: AppUIUtils.primaryBorderRadius,
//       borderSide: BorderSide(
//         color: kColorRed,
//         width: error ? 0.7 : AppUIUtils.borderWidth,
//       ),
//     );
//   }
// }
