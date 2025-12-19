
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';

import '../../app_constants/color_constants.dart';
import '../text_styles/text_styles.dart';
import '../ui/app_ui_utils.dart';
import 'app_spaces.dart';
import 'app_text.dart';


backButtonWithText(BuildContext context,
    {required Function() onTap,
    String? text,
    bool isShowBackButton = true,
    double? fontSize}) {
  return Row(
    children: [
      if (isShowBackButton)
        GestureDetector(
          onTap: onTap,
          child: SvgPicture.asset(
            "ImageConstants.icBack",
            height: AppUIUtils.iconHeight,
            width: AppUIUtils.iconWidth,
          ),
        ),
      AppSpaces.h16,
      SizedBox(
        width: 0.65.screenWidth,
        child: AppText(
          text: text ?? '',
          maxLines: 6,
          style: TextStyles.kPrimarySemiBold(
            fontSize: fontSize ?? TextStyles.k20FontSize,
            colors: kColorPrimary,
          ),
        ),
      )
    ],
  );
}
