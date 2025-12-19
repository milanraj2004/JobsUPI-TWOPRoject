import 'package:flutter/material.dart';

import '../../db/prefs.dart';
import '../dialogs/app_dialogs.dart';

class AppInkWell extends StatelessWidget {
  // const AppInkWell({super.key});
  final Function() onTap;
  final Widget child;

  const AppInkWell({super.key, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (Prefs.isLogin == false) {
          // AppDialogs.showGuestUserDialog();
        } else {
          onTap();
        }
      },
      child: child,
    );
  }
}
