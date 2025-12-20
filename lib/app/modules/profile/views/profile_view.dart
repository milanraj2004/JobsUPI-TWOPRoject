import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intransit/app_constants/color_constants.dart';
import 'package:intransit/widgets/toolbar.dart';
import '../../../routes/app_pages.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kColorBlack,
      appBar: Toolbar(title: "Profile"),
      body: Obx(
            () => Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🧑 Student Section
              Text(
                "Student Profile",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: kColorWhite,
                ),
              ),
              const SizedBox(height: 12),

              // Student Name
              Text(
                controller.studentName.value,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: kColorWhite,
                ),
              ),
              const SizedBox(height: 6),

              // Student Phone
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

              // 🏢 NSDC Linked to Student
              Text(
                "Linked NSDC Organization",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: kColorWhite,
                ),
              ),
              const SizedBox(height: 10),

              // NSDC Name
              Text(
                controller.nsdcName.value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kColorWhite,
                ),
              ),

              const SizedBox(height: 6),

              // Dummy Website Clickable
              InkWell(
                onTap: () {
                  Get.toNamed(
                    Routes.PROFILE_DETAILS,
                    arguments: {"nsdcName": controller.nsdcName.value},
                  );
                },
                child: Text(
                  "🌐 www.nsdccompany.com",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blueAccent,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              const Spacer(),

              // Button Area Kept
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    Get.toNamed(
                      Routes.PROFILE_DETAILS,
                      arguments: {"nsdcName": controller.nsdcName.value},
                    );
                  },
                  child: const Text(
                    "View Student NSDC Details",
                    style: TextStyle(fontSize: 16, color: kColorWhite),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
