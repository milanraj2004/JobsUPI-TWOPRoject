import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:get/get.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';
import 'package:intransit/widgets/AppBgContainer.dart';
import 'package:intransit/widgets/AppTextFieldJobsUPI.dart';

import '../../../../app_constants/color_constants.dart';
import '../../../../app_constants/image_constants.dart';
import '../../../../utils/app_widgets/app_text_field.dart';
import '../../../../widgets/rounded_button.dart';
import '../../../routes/app_pages.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: AppBgContainer(
          child: SafeArea(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                  //  _logo(),

                    const SizedBox(height: 200),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: AppTextFieldJobsUPI(
                        label: "Name",
                        hint: "Enter your name",
                        isRequired: true,
                        controller: controller.nameController,


                      ),
                    ),
                    const SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: phoneNumberField(
                        phoneController: controller,
                        label: "Phone Number",
                        isRequired: true,
                      ),
                    ),
                    Obx(() {
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: AppTextFieldJobsUPI(
                          label: "Job Seeker",
                          isRequired: true,
                          readOnly: true, // dropdown text editable nahi
                          controller: TextEditingController(
                            text: controller.selectedJobSeeker.value,
                          ),
                          onTap: () {
                            Get.bottomSheet(
                              Container(
                                color: Colors.black,
                                child: ListView(
                                  shrinkWrap: true,
                                  children: controller.jobSeekerList.map((item) {
                                    return ListTile(
                                      title: Text(item, style: const TextStyle(color: Colors.white),),
                                      onTap: () {
                                        controller.selectedJobSeeker.value = item;
                                        Get.back();
                                      },
                                    );
                                  }).toList(),
                                ),
                              ),
                            );
                          },
                          suffixIcon: const Icon(
                            Icons.arrow_drop_down_circle_rounded,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 30),
                    _ButtonsPadded(controller),
                  ],
                ),
              )))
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
Widget phoneNumberField({
  required LoginController phoneController,
  required String label,
  bool isRequired = false,
  String? errorText,
  ValueChanged<String>? onTextChange,
}) {
  return TextFormField(
    controller: phoneController.phoneNumberController,
    keyboardType: TextInputType.phone,
    onChanged: onTextChange,
    style: const TextStyle(color: Colors.white), // Text black
    decoration: InputDecoration(
      labelText: isRequired ? "$label " : label,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      labelStyle: const TextStyle(
        color: Colors.white, // 👉 Label white
        fontWeight: FontWeight.w500,
      ),
      errorText: errorText,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kborderColorZuApp),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: kColorSecondary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: kColorSecondary, width: 1.5),
      ),

      // 👉 Country Picker
      prefixIcon: Builder(
        builder: (ctx) => InkWell(
          onTap: () {
            showCountryPicker(
              context: ctx,
              showPhoneCode: true,
              onSelect: (country) {
                phoneController.setCountry(
                  "+${country.phoneCode}",
                  country.flagEmoji,
                );
              },
            );
          },
          child: Obx(
                () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(width: 10),
                Text(
                  phoneController.flagEmoji.value,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black, // 👉 black
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  phoneController.countryCode.value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white, // 👉 black
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  height: 24,
                  width: 1,
                  color: Colors.white, // 👉 divider black
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
        ),
      ),
    ),
    validator: (val) {
      if (isRequired && (val == null || val.isEmpty)) {
        return "This field is mandatory";
      }
      return null;
    },
  );
}

Widget _ButtonsPadded(LoginController controller) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      children: [
        AppButton(


          "Continue",
          fontSize: 18.appText,
          backgroundColor: kColorSecondary,
              () {
            Get.toNamed(Routes.VERIFICATION);
            //controller.signup(); //
          },

        ),
      ],
    ),
  );
}