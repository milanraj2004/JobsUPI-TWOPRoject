import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intransit/utils/app_widgets/app_size_extension.dart';
import '../../../../app_constants/color_constants.dart';
import '../../../../widgets/rounded_button.dart';
import '../../../../widgets/toolbar.dart';
import '../../../routes/app_pages.dart';
import '../controllers/profile_details_controller.dart';

class ProfileDetailsView extends GetView<ProfileDetailsController> {
  const ProfileDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: Toolbar(title: controller.nsdcName.value),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Company Logo Placeholder
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.business, color: Colors.white, size: 60),
            ),

            const SizedBox(height: 20),

            // Company Name
            Text(
              controller.nsdcName.value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Website Link Dummy
            InkWell(
              onTap: () {
                // Later open browser
              },
              child: const Text(
                "🌐 www.nsdccompany.com",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blueAccent,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // About Section
            _sectionTitle("About Company"),
            _sectionValue(
                "NSDC Company provides training and development services across India. "
                    "Helping students to upskill and get certified."
            ),

            const SizedBox(height: 20),

            // Address
            _sectionTitle("📍 Address"),
            _sectionValue("New Delhi, India"),

            const SizedBox(height: 20),

            // Contact
            _sectionTitle("📞 Contact"),
            _sectionValue("+91 98765 43210"),

            const SizedBox(height: 20),

            // Email
            _sectionTitle("✉️ Email"),
            _sectionValue("support@nsdccompany.com"),

            const SizedBox(height: 30),

            // Button - Visit Website
            _ButtonsPadded(controller),


            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Title Style Widget
  Widget _sectionTitle(String title) => Align(
    alignment: Alignment.centerLeft,
    child: Text(
      title,
      style: const TextStyle(
        color: Colors.white70,
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
    ),
  );

  // Value Style Widget
  Widget _sectionValue(String value) => Align(
    alignment: Alignment.centerLeft,
    child: Text(
      value,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 15,
        height: 1.4,
      ),
    ),
  );
}
Widget _ButtonsPadded(ProfileDetailsController controller) {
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
              Routes.CHAT,
              arguments: {"nsdcName": controller.nsdcName.value},
            );
          },
        ),
      ],
    ),
  );
}