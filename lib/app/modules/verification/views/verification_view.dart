import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';
import 'package:intransit/widgets/AppBgContainer.dart';
import 'package:pinput/pinput.dart';

import '../../../../app_constants/color_constants.dart';
import '../../../../app_constants/image_constants.dart';
import '../../../../utils/app_widgets/app_text.dart';
import '../../../../widgets/rounded_button.dart';
import '../../../routes/app_pages.dart';
import '../controllers/verification_controller.dart';

class VerificationView extends GetView<VerificationController> {
  const VerificationView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kColorBlack,
      appBar: AppBar(
       backgroundColor: kColorBlack,
       surfaceTintColor: kColorWhite,
      ),
      body: AppBgContainer(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(

            ),
            child: Column(
              children: [
                _logo(),
                _header("+91 8084388585"),
                const SizedBox(height: 30),

                Center(
                  child: Pinput(
                    length: 6,
                    controller: controller.pinController,
                    focusedPinTheme: controller.defaultPinTheme.copyDecorationWith(
                      color: Colors.transparent,
                      border: Border.all(color: kColorPrimary),
                    ),
                    onChanged: (val) {
                     ////// controller.checkButtonState(); // ✅ OTP type karte hi check karo
                    },
                    onCompleted: (code) {
                      //controller.userEnterOtp = code;
                      //controller.checkButtonState();
                    },
                    defaultPinTheme: controller.defaultPinTheme,
                  ),
                ),
                const SizedBox(height: 50),
                _ButtonsPadded(controller)
              ],
            ),
          ))
    );
  }
}
Widget _logo() {
  return Padding(
    padding: const EdgeInsets.only(top: 95, bottom: 30),
    child: Center(
      child: Image.asset(
        ImageConstants.imgLogo,
        width: Get.width * 0.6,
      ),
    ),
  );
}
Widget _header(String phoneNumber) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      AppTextBold(
        text: "Enter OTP",
        fontSize: 24.appText,
        color: kColorWhite,
        align: TextAlign.center,
      ),
      const SizedBox(height: 12),
      SizedBox(
        width: Get.width * 0.6,
        child: AppText(
          text: "We’ve sent the code to your phone number - $phoneNumber",
          align: TextAlign.center,
          color: kColorTextGray1,
          fontSize: 13.appText,
          overflow: TextOverflow.visible,
        ),
      ),
    ],
  );
}
Widget _ButtonsPadded(VerificationController controller) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      children: [
        AppButton(


          "Continue",
          fontSize: 18.appText,
          backgroundColor: kColorSecondary,
              () {
            Get.toNamed(Routes.BOTTOM_NAVIGATION_BAR);
            //controller.signup(); //
          },

        ),
      ],
    ),
  );
}