// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:the_gala/app_constants/color_constants.dart';
// import 'package:the_gala/utils/app_widgets/app_text.dart';
// import 'package:the_gala/utils/text_styles/text_styles.dart';
// import 'package:the_gala/utils/ui/app_ui_utils.dart';
//
//
// class AppDropDownWithCheckBox extends StatefulWidget {
//   final String hintText;
//   final List<String> items;
//   final Function(List<String>) callBack;
//
//   const AppDropDownWithCheckBox(
//       {super.key,
//       required this.items,
//       required this.callBack,
//       required this.hintText});
//
//   @override
//   State<AppDropDownWithCheckBox> createState() =>
//       _AppDropDownWithCheckBoxState();
// }
//
// class _AppDropDownWithCheckBoxState extends State<AppDropDownWithCheckBox> {
//   String? selectedValue;
//   List<String> selectedItems = [];
//   final TextEditingController textEditingController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonHideUnderline(
//       child: DropdownButton2<String>(
//         isExpanded: true,
//         // hint: Text(
//         // widget.hintText,
//         // style: TextStyle(
//         //   fontSize: 14,
//         //   color: Theme.of(context).hintColor,
//         // ),
//         // ),
//         items: widget.items.map((item) {
//           return DropdownMenuItem(
//             value: item,
//             //disable default onTap to avoid closing menu when selecting an item
//             enabled: false,
//             child: StatefulBuilder(
//               builder: (context, menuSetState) {
//                 final isSelected = selectedItems.contains(item);
//                 return InkWell(
//                   onTap: () {
//                     isSelected
//                         ? selectedItems.remove(item)
//                         : selectedItems.add(item);
//                     //This rebuilds the StatefulWidget to update the button's text
//                     setState(() {});
//                     //This rebuilds the dropdownMenu Widget to update the check mark
//                     menuSetState(() {});
//                   },
//                   child: Container(
//                     height: double.infinity,
//                     padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                     // decoration: BoxDecoration(color: kColorBackground),
//                     child: Column(
//                       children: [
//                         Row(
//                           children: [
//                             if (isSelected)
//                               const Icon(Icons.check_box_outlined)
//                             else
//                               const Icon(Icons.check_box_outline_blank),
//                             const SizedBox(width: 16),
//                             Expanded(
//                               child: AppText(
//                                 text: item,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyles.kPrimaryBoldPoppins(
//                                   fontSize: TextStyles.k24FontSize,
//                                   colors: kColorSecondPrimary,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           );
//         }).toList(),
//         //Use last selected item as the current value so if we've limited menu height, it scroll to last item.
//         value: selectedItems.isEmpty ? null : selectedItems.last,
//         onChanged: (String? value) {
//           // setState(() {
//           // selectedValue = value;
//           // });
//         },
//         onMenuStateChange: (isOpen) {
//           if (!isOpen) {
//             widget.callBack(selectedItems);
//             textEditingController.clear();
//           }
//           setState(() {});
//         },
//         selectedItemBuilder: (context) {
//           return widget.items.map(
//             (item) {
//               return SingleChildScrollView(
//                 padding: EdgeInsets.zero,
//                 scrollDirection: Axis.horizontal,
//                 child: Container(
//                   alignment: AlignmentDirectional.centerStart,
//                   child: AppText(
//                     text: selectedItems.join(', '),
//                     style: TextStyles.kPrimaryBoldPoppins(
//                       fontSize: TextStyles.k24FontSize,
//                       colors: kColorBackground,
//                     ),
//                     maxLines: 1,
//                   ),
//                 ),
//               );
//             },
//           ).toList();
//         },
//         iconStyleData: IconStyleData(
//           icon: SvgPicture.asset('kIconDropDown'),
//         ),
//         buttonStyleData: ButtonStyleData(
//             padding: const EdgeInsets.only(left: 16, right: 8),
//             height: 52,
//             decoration: BoxDecoration(
//               color: kColorSecondPrimary,
//               borderRadius: AppUIUtils.primaryBorderRadius,
//             )
//             // width: 140,
//             ),
//         dropdownStyleData: const DropdownStyleData(
//           decoration: BoxDecoration(
//             color: kColorBackground,
//           ),
//         ),
//         menuItemStyleData: const MenuItemStyleData(
//           height: 52,
//           padding: EdgeInsets.zero,
//         ),
//         dropdownSearchData: DropdownSearchData(
//           searchController: textEditingController,
//           searchInnerWidgetHeight: 50,
//           searchInnerWidget: Container(
//             height: 50,
//             padding: const EdgeInsets.only(
//               top: 8,
//               bottom: 4,
//               right: 8,
//               left: 8,
//             ),
//             child: TextFormField(
//               expands: true,
//               maxLines: null,
//               controller: textEditingController,
//               decoration: InputDecoration(
//                 isDense: true,
//                 contentPadding: const EdgeInsets.symmetric(
//                   horizontal: 10,
//                   vertical: 8,
//                 ),
//                 hintText: 'Search for an item...',
//                 hintStyle: const TextStyle(fontSize: 12),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             ),
//           ),
//           searchMatchFn: (item, searchValue) {
//             return item.value.toString().contains(searchValue);
//           },
//         ),
//       ),
//     );
//   }
// }
