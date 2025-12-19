
import 'package:flutter/material.dart';

import '../app_constants/color_constants.dart';
import '../utils/app_widgets/app_text.dart';


class AppIconButton extends StatelessWidget {
  final String text;
  final VoidCallback click;
  final bool showBorder;
  final Color borderColor;
  final Color textColor;
  final Widget icon;

  const AppIconButton({
    required this.text,
    required this.click,
    required this.icon,
    this.showBorder = true,
    this.textColor = kColorPrimary,
    this.borderColor = kColorPrimary,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kColorWhite,
      clipBehavior: Clip.hardEdge,
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      child: InkWell(
        // splashColor: Colors.red,
        onTap: () {
          click();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(16)),
            border: Border.all(
              color: showBorder ? borderColor : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              icon,
              const SizedBox(width: 10),
              AppTextMedium(text: text, color: textColor),

              // SvgPicture.asset(ImageConstants.tutorialArrow)
            ],
          ),
        ),
      ),
    );
  }
}
