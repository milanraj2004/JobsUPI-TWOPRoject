import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../app_constants/color_constants.dart';
import '../app_constants/image_constants.dart';
import '../generated/locales.g.dart';
import '../utils/app_widgets/AppSvgPicture.dart';
import '../utils/app_widgets/app_text.dart';
import '../widgets/text_utils.dart';

class Toolbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final SystemUiOverlayStyle statusColor;
  final Color backgroundColor;
  final Color iconAndTextColor;
  final double height;
  final VoidCallback? onBackTap;
  final bool showDivider;

  /// 🟢 Optional right-side text button
  final String? rightText;
  final VoidCallback? onRightTap;

  const Toolbar({
    super.key,
    required this.title,
    this.statusColor = SystemUiOverlayStyle.light,
    this.backgroundColor = Colors.black,
    this.iconAndTextColor = Colors.white,
    this.height = kToolbarHeight,
    this.onBackTap,
    this.showDivider = true,
    this.rightText,     // optional
    this.onRightTap,    // optional
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.black,
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor,
      elevation: 0,
      centerTitle: true,
      systemOverlayStyle: statusColor,
      toolbarHeight: height,

      /// 🔙 Back Button
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios, size: 20, color: iconAndTextColor),
        onPressed: onBackTap ?? () => Get.back(result: true),
      ),

      /// 🔹 Title
      title: Text(
        title,
        style: TextStyle(
          color: iconAndTextColor,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),

      /// 🔹 Right-side Text Button (optional)
      actions: (rightText != null && rightText!.isNotEmpty)
          ? [
        TextButton(
          onPressed: onRightTap,
          child: Text(
            rightText!,
            style: TextStyle(
              color: iconAndTextColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ]
          : [],

      /// 🔹 Optional Divider
      bottom: showDivider
          ? PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: Colors.white24,
        ),
      )
          : null,
    );
  }
}
