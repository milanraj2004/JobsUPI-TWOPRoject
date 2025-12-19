import 'package:flutter/material.dart';

import '../../app_constants/color_constants.dart';


class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.body,
    super.key,
    this.bgColor,
    this.appBar,
    this.bottomNavigationBar,
    this.drawer,
    this.floatingActionButton,
    this.resizeToAvoidBottomInset,
    this.isShowTopBarImg = false,
  });

  final Widget body;
  final Color? bgColor;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? floatingActionButton;
  final bool? resizeToAvoidBottomInset;
  final bool? isShowTopBarImg;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: appBar,
        bottomNavigationBar: bottomNavigationBar,
        backgroundColor: bgColor ?? kColorBackground,
        drawer: drawer,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset ?? false,
        body: SafeArea(
          child: Stack(
            children: [
              if (isShowTopBarImg ?? false) _topBarWidget(),
              body,
            ],
          ),
        ),
      ),
    );
  }

  _topBarWidget() {
    return Stack(
      children: [
        // SvgPicture.asset(kImgTopBar),
        Container(
          color: kColorWhite.withOpacity(0.8),
        ),
      ],
    );
  }
}
