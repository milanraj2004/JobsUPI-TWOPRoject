import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intransit/app_constants/color_constants.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';
import 'package:intransit/widgets/toolbar.dart';
import '../../../../widgets/rounded_button.dart';
import '../../../routes/app_pages.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  // Controller inject here
  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kColorBlack,
      appBar: Toolbar(title: "Profile"),
      body: Obx(
            () => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Student Name
              Text(
                controller.studentName.value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: kColorWhite,
                ),
              ),
              const SizedBox(height: 6),

              // Phone Number
              Text(
                "📱 ${controller.phoneNumber.value}",
                style: const TextStyle(
                  fontSize: 18,
                  color: kColorWhite,
                ),
              ),
              const SizedBox(height: 20),

              const Divider(color: kGreyZuColorApp),
              const SizedBox(height: 20),

              // NSDC Name Title
              Text(
                "NSDC Association",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 5),

              // NSDC Name (white, bold)
              Text(
                controller.nsdcName.value,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: kColorWhite,
                ),
              ),
              const SizedBox(height: 4),

              // Dummy Website Clickable
              InkWell(
                onTap: () {
                  Get.toNamed(
                    Routes.PROFILE_DETAILS,
                    arguments: {
                      "nsdcName": controller.nsdcName.value,
                    },
                  );
                },
                child:  GestureDetector(
                  onTap: (){
                    Get.toNamed(
                      Routes.PROFILE_DETAILS,
                      arguments: {"nsdcName": controller.nsdcName.value},
                    );

                  },
                  child: Text(
                    "www.nsdccompany.com",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.blueAccent,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 350),

              // Button area if needed later
              // _ButtonsPadded(controller),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _ButtonsPadded(ProfileController controller) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      children: [
        AppButton(
          "View Profile Details",
          fontSize: 18.appText,
          backgroundColor: kColorSecondary,
              () {
            Get.toNamed(
              Routes.PROFILE_DETAILS,
              arguments: {"nsdcName": controller.nsdcName.value},
            );
          },
        ),
      ],
    ),
  );
}
