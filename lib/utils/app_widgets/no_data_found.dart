
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';

import '../../app_constants/color_constants.dart';
import '../text_styles/text_styles.dart';
import 'AppSvgPicture.dart';
import 'app_spaces.dart';
import 'app_text.dart';

/*noDataFound({required String text}) {
  return Center(
    child: AppText(
      text: text,
      style: TextStyles.kPrimarySemiBold(
          fontSize: TextStyles.k18FontSize, colors: kColorSecondPrimary),
    ),
  );
}*/

Widget noDataFound({
  required String title,
  required String subtitle,
  required String iconPath,
}) {
  return Padding(
    padding: const EdgeInsets.all(36),
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppSvgPicture(
            path: iconPath,
            //semanticsLabel: LocaleKeys.noDataFound.tr,
          ),
          AppSpaces.v16,
          AppTextBold(text: title, fontSize: 28.appText),
          AppText(
            text: subtitle,
            fontSize: 14.appText,
            color: kColorTextGray,
            maxLines: 15,
            align: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
