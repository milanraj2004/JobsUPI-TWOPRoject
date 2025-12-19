import 'package:flutter/material.dart';

import '../app_constants/image_constants.dart';

class AppBgContainer extends StatelessWidget {
  const AppBgContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: double.maxFinite,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageConstants.imgBg),
          fit: BoxFit.cover,
        ),
      ),
      child: child,
    );
  }
}
