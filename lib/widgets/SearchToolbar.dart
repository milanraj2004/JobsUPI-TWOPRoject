import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../app_constants/color_constants.dart';
import '../app_constants/image_constants.dart';
import '../generated/locales.g.dart';
import '../utils/app_widgets/app_text.dart';
import '../utils/app_widgets/app_text_field.dart';

class SearchToolbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String hintText; // 👈 अब optional भी होगा
  final TextEditingController? controller;
  final Function(String)? onChanged;

  const SearchToolbar({
    super.key,
    required this.title,
    this.hintText = "", // 👈 अगर कुछ ना दे तो बाद में handle करेंगे
    this.controller,
    this.onChanged,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 72);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(10),
        bottomRight: Radius.circular(10),
      ),
      child: Container(
        color: kColorRedVariant,
        child: SafeArea(
          bottom: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: LocaleKeys.backButton.tr,
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 26,
                      ),
                      onPressed: () => Get.back(),
                    ),
                    const SizedBox(width: 4),
                    AppTextBold(
                      text: title.tr,
                      fontSize: 18,
                      color: kColorWhite,
                    ),
                  ],
                ),
              ),

              // Search Field
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: AppTextField(
                    padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                    controller: controller,
                    onChanged: onChanged,
                    hintText: hintText.isEmpty
                        ? LocaleKeys.search.tr // 👈 default
                        : hintText,            // 👈 custom
                    prefix: Padding(
                      padding: const EdgeInsets.only(left: 13),
                      child: SvgPicture.asset(
                        semanticsLabel: hintText.isEmpty
                            ? LocaleKeys.search.tr
                            : hintText,
                        ImageConstants.ic_SearchField,
                        height: 15,
                        width: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
